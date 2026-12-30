//  Created by Miznah Almodaibri

import SwiftUI
import AVFoundation

struct AnswerPlayerView: View {
    let name: String    // اسم الفيديو بدون الامتداد

    @State private var player = AVQueuePlayer()
    @State private var looper: AVPlayerLooper?
    @State private var isPaused = false

    var body: some View {
        PlayerLayerView(player: player)
            .overlay {
                if isPaused {
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 56))
                        .foregroundStyle(.white)
                        .shadow(radius: 6)
                }
            }
            .contentShape(Rectangle())
            .onTapGesture {
                isPaused.toggle()
                if isPaused { player.pause() } else { player.play() }
            }
            .onAppear(perform: start)
            .onDisappear { player.pause() }
    }

    private func start() {
        if looper == nil,
           let url = Bundle.main.url(forResource: name, withExtension: "mp4")
               ?? Bundle.main.url(forResource: name, withExtension: "mov") {
            looper = AVPlayerLooper(player: player, templateItem: AVPlayerItem(url: url))
        }
        player.isMuted = true
        isPaused = false
        player.play()
    }
}

private struct PlayerLayerView: UIViewRepresentable {
    let player: AVPlayer

    final class PlayerUIView: UIView {
        override class var layerClass: AnyClass { AVPlayerLayer.self }
        var playerLayer: AVPlayerLayer { layer as! AVPlayerLayer }
    }

    func makeUIView(context: Context) -> PlayerUIView {
        let view = PlayerUIView()
        view.playerLayer.player = player
        view.playerLayer.videoGravity = .resizeAspect
        return view
    }

    func updateUIView(_ uiView: PlayerUIView, context: Context) {}
}
