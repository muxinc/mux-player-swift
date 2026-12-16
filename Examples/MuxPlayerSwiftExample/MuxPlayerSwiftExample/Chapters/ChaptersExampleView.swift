//
//  ChaptersExampleView.swift
//  MuxPlayerSwiftExample
//

import AVKit
import MuxPlayerSwift
import SwiftUI

struct ChaptersExampleView: View {
    @StateObject private var model = ChaptersExampleModel()

    var body: some View {
        VStack(spacing: 0) {
            ChaptersPlayerRepresentable(model: model)
                .aspectRatio(16 / 9, contentMode: .fit)

            List {
                switch model.state {
                case .loading:
                    ProgressView()
                case .failed(let message):
                    Text(message)
                        .foregroundStyle(.red)
                case .loaded where model.chapters.isEmpty:
                    Text("No chapters")
                        .foregroundStyle(.secondary)
                case .loaded:
                    ForEach(model.chapters.indices, id: \.self) { index in
                        Button {
                            model.seek(toChapterAt: index)
                        } label: {
                            ChapterRow(
                                chapter: model.chapters[index],
                                isCurrent: index == model.currentChapterIndex
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier("ChapterRow\(index)")
                    }
                }
            }
        }
        .navigationTitle("Chapters")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("ChaptersExampleView")
        .task {
            await model.loadChapters()
        }
    }
}

#Preview {
    NavigationStack {
        ChaptersExampleView()
    }
}

// MARK: - Chapter Row

private struct ChapterRow: View {
    let chapter: AssetChapter
    let isCurrent: Bool

    @State private var thumbnail: UIImage?

    var body: some View {
        HStack {
            if let thumbnail {
                Image(uiImage: thumbnail)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 80)
            }

            VStack(alignment: .leading) {
                Text(chapter.title ?? "Untitled")
                Text(
                    Duration
                        .seconds(chapter.timeRange.start.seconds)
                        .formatted(.time(pattern: .minuteSecond))
                )
                .font(.subheadline)
                .foregroundStyle(.secondary)
            }

            Spacer()

            if isCurrent {
                Image(systemName: "checkmark")
                    .foregroundStyle(.tint)
            }
        }
        .contentShape(Rectangle())
        .task {
            thumbnail = try? await chapter.images.first?.loadImageForDisplay()
        }
    }
}

// MARK: - Model

@MainActor
final class ChaptersExampleModel: ObservableObject {
    enum State {
        case loading
        case loaded
        case failed(String)
    }

    // TODO: Replace with a production playback ID that has chapters
    private static let playbackID = "dgTXAe8802y82E8ajUOL1yKHtbXfMNcDTSYMW00Yq00aTs"
    private static let customDomain = "staging.mux.com"

    let playerViewController: AVPlayerViewController

    @Published private(set) var state: State = .loading
    @Published private(set) var chapters: [AssetChapter] = []
    @Published private(set) var currentChapterIndex: Int?

    private var timeObserver: Any?

    init() {
        let monitoringOptions: MonitoringOptions
        if let environmentKey = ProcessInfo.processInfo.environmentKey {
            monitoringOptions = MonitoringOptions(
                environmentKey: environmentKey,
                playerName: "MuxPlayerSwift-ChaptersExample"
            )
        } else {
            monitoringOptions = MonitoringOptions(
                playbackID: Self.playbackID
            )
        }

        playerViewController = AVPlayerViewController(
            playbackID: Self.playbackID,
            playbackOptions: PlaybackOptions(
                customDomain: Self.customDomain
            ),
            monitoringOptions: monitoringOptions
        )
    }

    func loadChapters() async {
        guard let player = playerViewController.player,
              let asset = player.currentItem?.asset else {
            state = .failed("No player item")
            return
        }

        do {
            chapters = try await AssetChapter.load(from: asset)
            state = .loaded
        } catch {
            state = .failed(error.localizedDescription)
            return
        }

        timeObserver = player.addPeriodicTimeObserver(
            forInterval: CMTime(value: 1, timescale: 4),
            queue: .main
        ) { [weak self] time in
            Task { @MainActor in
                self?.updateCurrentChapter(at: time)
            }
        }

        player.play()
    }

    func seek(toChapterAt index: Int) {
        playerViewController.player?.seek(
            to: chapters[index].timeRange.start,
            toleranceBefore: .zero,
            toleranceAfter: .zero
        )
    }

    func stop() {
        if let timeObserver {
            playerViewController.player?.removeTimeObserver(timeObserver)
            self.timeObserver = nil
        }
        playerViewController.player?.pause()
        playerViewController.stopMonitoring()
    }

    private func updateCurrentChapter(at time: CMTime) {
        let index = chapters.lastIndex { $0.timeRange.start <= time }
        if index != currentChapterIndex {
            currentChapterIndex = index
        }
    }
}

// MARK: - UIKit Bridge

private struct ChaptersPlayerRepresentable: UIViewControllerRepresentable {
    let model: ChaptersExampleModel

    func makeCoordinator() -> ChaptersExampleModel {
        model
    }

    func makeUIViewController(context: Context) -> AVPlayerViewController {
        model.playerViewController
    }

    func updateUIViewController(
        _ uiViewController: AVPlayerViewController,
        context: Context
    ) {}

    static func dismantleUIViewController(
        _ uiViewController: AVPlayerViewController,
        coordinator: ChaptersExampleModel
    ) {
        coordinator.stop()
    }
}
