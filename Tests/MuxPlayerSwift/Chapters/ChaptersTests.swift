//
//  ChaptersTests.swift
//  MuxPlayerSwift
//


import AVFoundation
import MuxPlayerSwift
import Testing

let publicVariantPlaylistURL =
    "https://devstreaming-cdn.apple.com/videos/streaming/examples/bipbop_16x9/gear4/prog_index.m3u8"

let publicVariantPlaylistContents = """
#EXTM3U
#EXT-X-TARGETDURATION:11
#EXT-X-VERSION:4
#EXT-X-MEDIA-SEQUENCE:0
#EXT-X-PLAYLIST-TYPE:VOD
#EXTINF:9.9766,    
#EXT-X-BYTERANGE:1210156@0
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1190040@1210156
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1190792@2400196
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1213540@3590988
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1194176@4804528
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1194364@5998704
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1215232@7193068
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1192860@8408300
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1193424@9601160
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1215044@10794584
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1194176@12009628
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1195116@13203804
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1219744@14398920
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1198124@15618664
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1195492@16816788
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1218992@18012280
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1198876@19231272
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1198876@20430148
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1223316@21629024
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1199628@22852340
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1201132@24051968
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1225008@25253100
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1203576@26478108
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1201884@27681684
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1222188@28883568
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1201696@30105756
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1201884@31307452
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1224632@32509336
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1202824@33733968
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1202636@34936792
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1182520@36139428
main.ts
#EXTINF:9.9766,    
#EXT-X-BYTERANGE:1225760@37321948
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1206208@38547708
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1207712@39753916
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1222940@40961628
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1202260@42184568
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1206584@43386828
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1225196@44593412
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1205832@45818608
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1206208@47024440
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1226700@48230648
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1206960@49457348
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1206020@50664308
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1227640@51870328
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1208088@53097968
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1209404@54306056
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1230836@55515460
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1207712@56746296
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1210344@57954008
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1230084@59164352
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1210720@60394436
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1213352@61605156
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1235536@62818508
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1213540@64054044
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1212788@65267584
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1231588@66480372
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1211848@67711960
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1213728@68923808
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1234972@70137536
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1212600@71372508
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1179512@72585108
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1212600@73764620
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1234032@74977220
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1215796@76211252
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1213164@77427048
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1235160@78640212
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1214856@79875372
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1210908@81090228
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1233280@82301136
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1212600@83534416
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1212412@84747016
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1235724@85959428
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1216360@87195152
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1217864@88411512
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1238920@89629376
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1218616@90868296
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1218616@92086912
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1241176@93305528
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1221248@94546704
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1218992@95767952
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1240612@96986944
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1222188@98227556
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1221812@99449744
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1242492@100671556
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1219368@101914048
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1220684@103133416
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1243056@104354100
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1222564@105597156
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1220872@106819720
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1197184@108040592
main.ts
#EXTINF:9.9766,    
#EXT-X-BYTERANGE:1243056@109237776
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1222000@110480832
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1224444@111702832
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1246064@112927276
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1224820@114173340
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1227264@115398160
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1247756@116625424
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1227264@117873180
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1229144@119100444
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1249636@120329588
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1224820@121579224
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1225196@122804044
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1241928@124029240
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1225008@125271168
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1226888@126496176
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1247192@127723064
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1226888@128970256
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1228580@130197144
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1250764@131425724
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1228956@132676488
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1229708@133905444
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1253960@135135152
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1232152@136389112
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1233280@137621264
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1250764@138854544
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1228768@140105308
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1231588@141334076
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1253772@142565664
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1231400@143819436
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1233844@145050836
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1199440@146284680
main.ts
#EXTINF:9.9766,    
#EXT-X-BYTERANGE:1255088@147484120
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1234972@148739208
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1236288@149974180
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1256216@151210468
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1236476@152466684
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1232528@153703160
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1255652@154935688
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1234408@156191340
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1234032@157425748
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1254900@158659780
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1235536@159914680
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1236100@161150216
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1259600@162386316
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1234972@163645916
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1235724@164880888
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1256780@166116612
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1236476@167373392
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1236288@168609868
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1257720@169846156
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1238920@171103876
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1240424@172342796
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1260728@173583220
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1241928@174843948
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1238732@176085876
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1260728@177324608
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1240048@178585336
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1238356@179825384
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1259788@181063740
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1239484@182323528
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1211848@183563012
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1242116@184774860
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1262420@186016976
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1241740@187279396
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1242680@188521136
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1264112@189763816
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1242116@191027928
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1244372@192270044
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1263924@193514416
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1243056@194778340
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1244936@196021396
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1265804@197266332
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1242304@198532136
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1246064@199774440
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1265240@201020504
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1243620@202285744
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1245500@203529364
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1268436@204774864
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1245312@206043300
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1247380@207288612
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1267120@208535992
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1248696@209803112
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1249448@211051808
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1273700@212301256
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1249636@213574956
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1248132@214824592
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1270880@216072724
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1249260@217343604
main.ts
#EXTINF:10.01,    
#EXT-X-BYTERANGE:1250764@218592864
main.ts
#EXTINF:9.9433,    
#EXT-X-BYTERANGE:1215420@219843628
main.ts
#EXTINF:4.2151,    
#EXT-X-BYTERANGE:571332@221059048
main.ts
#EXT-X-ENDLIST
"""

let multivariant = """
#EXTM3U
#EXT-X-VERSION:6
#EXT-X-INDEPENDENT-SEGMENTS

#EXT-X-SESSION-DATA:DATA-ID="com.apple.hls.chapters",URI="chapters.json"

#EXT-X-STREAM-INF:BANDWIDTH=1827265,AVERAGE-BANDWIDTH=1500000,CODECS="mp4a.40.2,avc1.4d401f",RESOLUTION=960x540,FRAME-RATE=30.000
variant.m3u8

"""

let variant = """
#EXTM3U
#EXT-X-VERSION:3
#EXT-X-TARGETDURATION:6
#EXT-X-ENDLIST

"""

let chaptersJSON = """
[
  {
    "chapter": 1,
    "start-time": 0,
    "duration": 300,
    "titles": [
      { "language": "en", "title": "Cold Open" },
      { "language": "es", "title": "Apertura en frío" },
      { "language": "ja", "title": "コールドオープン" }
    ],
    "images": [
      { "image-category": "thumbnail", "pixel-width": 640, "pixel-height": 360,
        "url": "https://picsum.photos/id/1053/640/360.jpg", "another-random-key": "and its value" },
      { "image-category": "thumbnail-en", "pixel-width": 640, "pixel-height": 360,
        "url": "https://picsum.photos/id/1053/640/360.jpg", "language": "en" },
      { "image-category": "hd", "pixel-width": 1920, "pixel-height": 1080,
        "url": "https://picsum.photos/id/1053/1920/1080.jpg" },
      { "image-category": "rel", "pixel-width": 1920, "pixel-height": 1080,
        "url": "1080.jpg" }
    ],
    "metadata": [
      { "key": "com.mux.demo.speaker", "value": "Bip", "language": "en" },
      { "key": "com.mux.demo.confidence", "value": 0.97 },
      { "key": "com.mux.demo.tags", "value": ["intro", "titles"] }
    ]
  },
  {
    "chapter": 2,
    "start-time": 300,
    "duration": 300,
    "titles": [
      { "language": "en", "title": "The Setup" },
      { "language": "es", "title": "La preparación" }
    ],
    "images": [
      { "image-category": "thumbnail", "pixel-width": 640, "pixel-height": 360,
        "url": "https://picsum.photos/id/509/640/360.jpg" }
    ],
    "metadata": [
      { "key": "com.mux.demo.speaker", "value": "Bop", "language": "en" },
      { "key": "com.mux.demo.scene", "value": { "location": "studio", "take": 3 } }
    ]
  },
  {
    "chapter": 3,
    "start-time": 600,
    "duration": 300,
    "titles": [
      { "language": "en", "title": "Rising Action" },
      { "language": "es", "title": "Acción creciente" }
    ],
    "images": [
      { "image-category": "thumbnail", "pixel-width": 640, "pixel-height": 360,
        "url": "https://picsum.photos/id/2/640/360.jpg" }
    ],
    "metadata": [
      { "key": "com.mux.demo.tags", "value": ["action"] }
    ]
  },
  {
    "chapter": 4,
    "start-time": 900,
    "duration": 300,
    "titles": [
      { "language": "en", "title": "The Turn" },
      { "language": "es", "title": "El giro" }
    ],
    "images": [
      { "image-category": "thumbnail", "pixel-width": 640, "pixel-height": 360,
        "url": "https://picsum.photos/id/510/640/360.jpg" }
    ]
  },
  {
    "chapter": 5,
    "start-time": 1200,
    "duration": 300,
    "titles": [
      { "language": "en", "title": "Climax" },
      { "language": "es", "title": "Clímax" }
    ],
    "images": [
      { "image-category": "thumbnail", "pixel-width": 640, "pixel-height": 360,
        "url": "https://picsum.photos/id/853/640/360.jpg" }
    ]
  },
  {
    "chapter": 6,
    "start-time": 1500,
    "duration": 300,
    "titles": [
      { "language": "und", "title": "6" },
      { "language": "en", "title": "Credits" }
    ],
    "images": [
      { "image-category": "thumbnail", "pixel-width": 640, "pixel-height": 360,
        "url": "https://picsum.photos/id/1014/640/360.jpg" }
    ],
    "metadata": [
      { "key": "com.mux.demo.endcard", "value": true }
    ]
  }
]
"""

final class LocalHLSResourceLoaderDelegate: NSObject, AVAssetResourceLoaderDelegate {
    let queue = DispatchQueue(label: "test resource loader", target: .global(qos: .userInitiated))
    let scheme = "testcustom1234" // TODO: make unique?

    func resourceLoader(_ resourceLoader: AVAssetResourceLoader, shouldWaitForLoadingOfRequestedResource loadingRequest: AVAssetResourceLoadingRequest) -> Bool {

        let content: String
        switch loadingRequest.request.url?.lastPathComponent {
        case "chapters.json":
            content = chaptersJSON
        case "multivariant.m3u8":
            content = multivariant
        case "variant.m3u8":
            content = publicVariantPlaylistContents
        default:
            return false
        }

        let contentData = content.data(using: .utf8)!

        if let contentInformationRequest = loadingRequest.contentInformationRequest {
            contentInformationRequest.contentLength = numericCast(contentData.count)
            contentInformationRequest.isByteRangeAccessSupported = false
            if #available(iOS 16.0, *) {
                contentInformationRequest.isEntireLengthAvailableOnDemand = true
            }
        }

        if let dataRequest = loadingRequest.dataRequest {
            dataRequest.respond(with: contentData)
        }

        loadingRequest.finishLoading()

        return true
    }


}

struct AssetChapterTests {
    let resourceLoaderDelegate = LocalHLSResourceLoaderDelegate()

    func makeAsset() -> AVURLAsset {
        let asset = AVURLAsset(url: URL(string: "\(resourceLoaderDelegate.scheme)://example.local/multivariant.m3u8")!)
        asset.resourceLoader.setDelegate(resourceLoaderDelegate, queue: resourceLoaderDelegate.queue)
        return asset
    }

    @Test func `loads every chapter with its time range`() async throws {
        let chapters = try await AssetChapter.load(from: makeAsset(), preferredLanguages: ["en"])

        #expect(chapters.map(\.timeRange.start.seconds) == [0, 300, 600, 900, 1200, 1500])
        #expect(chapters.map(\.timeRange.duration.seconds) == [300, 300, 300, 300, 300, 300])
    }

    @Test(arguments: [
        ("en", ["Cold Open", "The Setup", "Rising Action", "The Turn", "Climax", "Credits"]),
        ("es", ["Apertura en frío", "La preparación", "Acción creciente", "El giro", "Clímax", nil]),
        ("ja", ["コールドオープン", nil, nil, nil, nil, nil]),
    ])
    func `title follows the preferred language`(language: String, expected: [String?]) async throws {
        let chapters = try await AssetChapter.load(from: makeAsset(), preferredLanguages: [language])

        #expect(chapters.map(\.title) == expected)
    }

    @Test func `returns no chapters when no preferred language matches`() async throws {
        let chapters = try await AssetChapter.load(from: makeAsset(), preferredLanguages: ["fr"])

        #expect(chapters.isEmpty)
    }

    @Test func `title uses the first matching preferred language`() async throws {
        let chapters = try await AssetChapter.load(from: makeAsset(), preferredLanguages: ["ja", "es"])

        #expect(chapters.map(\.title) == ["コールドオープン", "La preparación", "Acción creciente", "El giro", "Clímax", nil])
    }

    @Test func `title items follow the preferred language order`() async throws {
        let chapters = try await AssetChapter.load(from: makeAsset(), preferredLanguages: ["ja", "es"])

        #expect(chapters.map { $0.titleItems.map(\.extendedLanguageTag) } == [["ja", "es"], ["es"], ["es"], ["es"], ["es"], []])
    }

    @Test func `images carry category, size and resolved URL`() async throws {
        let chapters = try await AssetChapter.load(from: makeAsset(), preferredLanguages: ["en"])
        let images = try #require(chapters.first).images

        #expect(images.map(\.category) == ["thumbnail", "thumbnail-en", "hd", "rel"])
        #expect(images.map(\.pixelWidth) == [640, 640, 1920, 1920])
        #expect(images.map(\.pixelHeight) == [360, 360, 1080, 1080])
        #expect(images.map(\.url.absoluteString) == [
            "https://picsum.photos/id/1053/640/360.jpg",
            "https://picsum.photos/id/1053/640/360.jpg",
            "https://picsum.photos/id/1053/1920/1080.jpg",
            "\(resourceLoaderDelegate.scheme)://example.local/1080.jpg",
        ])
        #expect(chapters.dropFirst().map(\.images.count) == [1, 1, 1, 1, 1])
    }

    @Test func `separate loads compare equal`() async throws {
        let first = try await AssetChapter.load(from: makeAsset(), preferredLanguages: ["en"])
        let second = try await AssetChapter.load(from: makeAsset(), preferredLanguages: ["en"])

        #expect(first == second)
        #expect(Set(first) == Set(second))
    }
}
