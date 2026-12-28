import SwiftUI
import AVFoundation

/// فيديو صامت يتكرر، ويدعم الخلفية الشفافة
struct LoopingVideoView: UIViewRepresentable {
    let name: String
    var fill: Bool = false          // true = يملأ الإطار ويقص الزوائد

    func makeUIView(context: Context) -> PlayerView { PlayerView(name: name, fill: fill) }
    func updateUIView(_ uiView: PlayerView, context: Context) {}

    final class PlayerView: UIView {
        override class var layerClass: AnyClass { AVPlayerLayer.self }
        private let player = AVQueuePlayer()
        private var looper: AVPlayerLooper?

        init(name: String, fill: Bool) {
            super.init(frame: .zero)
            backgroundColor = .clear
            guard let url = Bundle.main.url(forResource: name, withExtension: "mov")
                    ?? Bundle.main.url(forResource: name, withExtension: "mp4") else {
                print("Video not found: \(name)")
                return
            }
            looper = AVPlayerLooper(player: player, templateItem: AVPlayerItem(url: url))
            player.isMuted = true
            let playerLayer = layer as! AVPlayerLayer
            playerLayer.player = player
            playerLayer.videoGravity = fill ? .resizeAspectFill : .resizeAspect
            playerLayer.pixelBufferAttributes = [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA
            ]
        }

        required init?(coder: NSCoder) { fatalError() }

        // يشتغل وهو ظاهر ويوقف لما يختفي
        override func didMoveToWindow() {
            super.didMoveToWindow()
            window == nil ? player.pause() : player.play()
        }
    }
}

#Preview {
    LoopingVideoView(name: "airport1")
        .frame(width: 169, height: 184)
}
