import AVFoundation
import Foundation
import UIKit

/// A chapter of an asset.
///
/// Other fields in the chapter's entry, such as `"metadata"`, are available through `metadataGroup`.
public struct AssetChapter: Hashable {
    /// The underlying `AVTimedMetadataGroup` for this chapter's metadata entry.
    public let metadataGroup: AVTimedMetadataGroup

    /// The time range for this chapter.
    ///
    /// The start corresponds to `"start-time"`. Duration corresponds to `"duration"` when present, otherwise calculated using the start of the following chapter entry.
    public var timeRange: CMTimeRange {
        metadataGroup.timeRange
    }

    /// The localized title for this chapter: the first available string in `titleItems`, in order of the preferred languages.
    public let title: String?

    /// The underlying `AVMetadataItem`s for this chapter's localized titles.
    ///
    /// Each item corresponds to an object in the `"titles"` array that AVFoundation selected for the preferred languages, so it may not include every entry. `"title"` is available via `.stringValue`, and `"language"` maps to `extendedLanguageTag`.
    public let titleItems: [AVMetadataItem]

    /// Images associated with this chapter.
    ///
    /// Each entry corresponds to an entry in `"images"`.
    public let images: [Image]

    public init(
        metadataGroup: AVTimedMetadataGroup,
        title: String?,
        titleItems: [AVMetadataItem],
        images: [Image]
    ) {
        self.metadataGroup = metadataGroup
        self.title = title
        self.titleItems = titleItems
        self.images = images
    }
}

extension AssetChapter {
    public struct Image: Hashable {
        /// The underlying `AVMetadataItem` for this image's metadata entry.
        public let metadataItem: AVMetadataItem

        /// A category as provided by `"image-category"` in this image's metadata entry.
        public let category: String?

        /// Height as specified by `"pixel-height"` in this image's metadata entry.
        public let pixelHeight: Int?

        /// Width as specified by `"pixel-width"` in this image's metadata entry.
        public let pixelWidth: Int?

        /// The `"url"` value in this image's metadata entry, resolved against the playlist's URL when relative.
        public let url: URL

        public init(
            metadataItem: AVMetadataItem,
            category: String?,
            pixelHeight: Int?,
            pixelWidth: Int?,
            url: URL
        ) {
            self.metadataItem = metadataItem
            self.category = category
            self.pixelHeight = pixelHeight
            self.pixelWidth = pixelWidth
            self.url = url
        }

        /// Load image data from the associated URL.
        public func loadImageData() async throws -> Data? {
            try await metadataItem.load(.dataValue)
        }

        /// Load and prepare the image for immediate display.
        public func loadImageForDisplay() async throws -> UIImage? {
            guard let imageData = try await loadImageData() else {
                return nil
            }
            return await UIImage(data: imageData)?.byPreparingForDisplay()
        }
    }
}

// Equality and hashing use the parsed values rather than the identity of the
// underlying AVFoundation objects, so separate loads of the same asset compare equal.
extension AssetChapter {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.timeRange == rhs.timeRange
            && lhs.title == rhs.title
            && lhs.images == rhs.images
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(title)
        hasher.combine(images)
    }
}

extension AssetChapter.Image {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.category == rhs.category
            && lhs.pixelHeight == rhs.pixelHeight
            && lhs.pixelWidth == rhs.pixelWidth
            && lhs.url == rhs.url
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(category)
        hasher.combine(pixelHeight)
        hasher.combine(pixelWidth)
        hasher.combine(url)
    }
}

extension AVMetadataExtraAttributeKey {
    static let iTunesImageResolution = Self("iTunesImageResolution")
}

extension AssetChapter {
    /// Reads the [JSON chapters](https://developer.apple.com/documentation/http-live-streaming/providing-javascript-object-notation-json-chapters) that AVFoundation parses out of a
    /// `EXT-X-SESSION-DATA:DATA-ID="com.apple.hls.chapters"` tag.
    /// Entries are filtered and localized according to the provided `preferredLanguages`.
    public static func load(
        from asset: AVAsset,
        preferredLanguages: [String] = Locale.preferredLanguages,
        isolation: isolated (any Actor)? = #isolation
    ) async throws -> [AssetChapter] {
        let groups = try await asset.loadChapterMetadataGroups(
            bestMatchingPreferredLanguages: preferredLanguages
        )

        var chapters: [AssetChapter] = []
        for group in groups {

            let titleItems = AVMetadataItem.metadataItems(
                from: group.items,
                filteredByIdentifier: .commonIdentifierTitle)
            let filteredSortedTitleItems = AVMetadataItem.metadataItems(
                from: titleItems,
                filteredAndSortedAccordingToPreferredLanguages: preferredLanguages)
            var title: String?
            for item in filteredSortedTitleItems {
                title = try await item.load(.stringValue)
                if title != nil { break }
            }

            let artworkItems = AVMetadataItem.metadataItems(
                from: group.items,
                filteredByIdentifier: .commonIdentifierArtwork)

            var images: [AssetChapter.Image] = []
            for artworkItem in artworkItems {
                guard let extraAttributes = try await artworkItem.load(.extraAttributes),
                      let urlString = extraAttributes[.valueURI] as? String,
                      let url = URL(
                        string: urlString,
                        relativeTo: (extraAttributes[.baseURI] as? String).flatMap(URL.init(string:))
                      )?.absoluteURL
                else { continue }

                let imageAttrs = extraAttributes[.iTunesImageResolution] as? [String: Any]
                let image = AssetChapter.Image(
                    metadataItem: artworkItem,
                    category: imageAttrs?["resolutionKey"] as? String,
                    pixelHeight: imageAttrs?["pixelHeight"] as? Int,
                    pixelWidth: imageAttrs?["pixelWidth"] as? Int,
                    url: url)
                images.append(image)
            }

            let chapter = AssetChapter(
                metadataGroup: group,
                title: title,
                titleItems: filteredSortedTitleItems,
                images: images)
            chapters.append(chapter)
        }

        return chapters
    }
}
