import SwiftUI
import AVFoundation

struct LoopingVideoView: UIViewRepresentable {
    let name: String
    var fills = false

    func makeUIView(context: Context) -> PlayerView {
        let view = PlayerView(name: name)
        if fills {
            (view.layer as! AVPlayerLayer).videoGravity = .resizeAspectFill
        }
        return view
    }

    func updateUIView(_ uiView: PlayerView, context: Context) {}

    final class PlayerView: UIView {
        override class var layerClass: AnyClass { AVPlayerLayer.self }
        private let player = AVQueuePlayer()
        private var looper: AVPlayerLooper?

        init(name: String) {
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
            playerLayer.videoGravity = .resizeAspect
            playerLayer.pixelBufferAttributes = [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA
            ]
        }

        required init?(coder: NSCoder) { fatalError() }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            window == nil ? player.pause() : player.play()
        }
    }
}

#Preview {
    LoopingVideoView(name: "WhereIsMyGate")
        .frame(width: 169, height: 184)
}
