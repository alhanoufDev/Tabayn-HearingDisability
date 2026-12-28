import SwiftUI
import AVKit

struct RootView: View {
    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            CategoryView { place in path.append(.phrases(place)) }
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .phrases(let place):
                        AirportView(place: place) { path.append(.showToStaff($0)) }
                    case .showToStaff(let request):
                        ShowToStaffView(request: request) { path.append(.staffReply($0)) }
                    case .staffReply(let answer):
                        AnswerVideoView(answer: answer)
                    }
                }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

/// واجهة رد الموظف: مقطع الإشارة + النص
struct AnswerVideoView: View {
    let answer: String
    @State private var player: AVPlayer?

    var body: some View {
        VStack(spacing: 24) {
            if let player {
                VideoPlayer(player: player)
                    .aspectRatio(16/9, contentMode: .fit)
            }
            Text(answer)
                .font(.largeTitle.bold())
        }
        .padding()
        .onAppear { playVideo() }
        .onDisappear { player?.pause() }
    }

    private func playVideo() {
        guard let name = AnswerVideo.video(for: answer) else {
            print("ما فيه اسم مقطع للرد: \(answer)")
            return
        }
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp4")
                ?? Bundle.main.url(forResource: name, withExtension: "mov")
        else {
            print("ملف المقطع غير موجود: \(name)")
            return
        }
        player = AVPlayer(url: url)
        player?.play()
    }
}

#Preview {
    RootView()
}
