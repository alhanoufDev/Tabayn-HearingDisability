//
//  AnswerVideoView.swift
//  Tabayn-HearingDisability
//
//  Created by Alhanouf Sultan on 22/07/1448 AH.
//

//
//  AnswerVideoView.swift
//  Tabayn-HearingDisability
//
//  Created by Alhanouf Sultan on 22/07/1448 AH.
//

import SwiftUI
import AVKit

struct AnswerVideoView: View {
    let answer: String
    @Environment(\.dismiss) private var dismiss

    private let teal = Color(hex: 0x0B626B)
    private let ink = Color(hex: 0x0B4F57)
    private let soft = Color(hex: 0x1C1C1E, alpha: 0.09)

    private var videoName: String? {
        Phrase.answerVideos[answer]
    }

    var body: some View {
        VStack(spacing: 0) {
            backButton
                .padding(.top, 2)

            Spacer()

            if let name = videoName {
                LoopingAnswerVideo(name: name)
                    .aspectRatio(16 / 9, contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(.white)
                            .shadow(color: soft, radius: 9, y: 6)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .strokeBorder(teal, lineWidth: 2)
                    )
            } else {
                unavailableVideoCard
            }

            Text(answer)
                .font(.custom("GeezaPro-Bold", size: 34))
                .foregroundStyle(teal)
                .multilineTextAlignment(.center)
                .padding(.top, 24)

            Spacer()
        }
        .padding(.horizontal, 24)
        .background(Color(hex: 0xF2F2F7).ignoresSafeArea())
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.light)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var backButton: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.backward")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(teal)
                    .frame(width: 48, height: 48)
                    .background(
                        Circle()
                            .fill(.white.opacity(0.65))
                            .shadow(color: soft, radius: 9, y: 6)
                    )
                    .overlay(Circle().strokeBorder(.white, lineWidth: 1))
            }
            .accessibilityLabel("رجوع")
            Spacer()
        }
    }

    private var unavailableVideoCard: some View {
        VStack(spacing: 10) {
            Image(systemName: "video.slash")
                .font(.system(size: 28, weight: .medium))
                .foregroundStyle(teal)
            Text("لا يوجد مقطع فيديو لهذا الرد")
                .font(.custom("GeezaPro", size: 17))
                .foregroundStyle(ink)
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(16 / 9, contentMode: .fit)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(.white.opacity(0.8))
                .shadow(color: soft, radius: 9, y: 6)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .strokeBorder(teal.opacity(0.4), lineWidth: 1.5)
        )
    }
}

/// مشغّل فيديو مع تكرار آمن عبر مراقب نهاية المقطع
private struct LoopingAnswerVideo: View {
    let name: String
    @State private var player: AVPlayer?
    @State private var endObserver: NSObjectProtocol?

    var body: some View {
        Group {
            if let player {
                VideoPlayer(player: player)
                    .onAppear { player.play() }
                    .onDisappear { player.pause() }
            } else {
                Color.black.opacity(0.06)
                    .overlay(
                        Text(name)
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                    )
            }
        }
        .onAppear { setupPlayerIfNeeded() }
        .onDisappear { cleanupObserver() }
    }

    private func setupPlayerIfNeeded() {
        guard player == nil, let url = Self.videoURL(for: name) else { return }
        let avPlayer = AVPlayer(url: url)
        avPlayer.isMuted = true

        endObserver = NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: avPlayer.currentItem,
            queue: .main
        ) { _ in
            avPlayer.seek(to: .zero)
            avPlayer.play()
        }

        player = avPlayer
        avPlayer.play()
    }

    private func cleanupObserver() {
        if let endObserver {
            NotificationCenter.default.removeObserver(endObserver)
            self.endObserver = nil
        }
    }

    private static func videoURL(for name: String) -> URL? {
        for ext in ["mp4", "mov", "m4v"] {
            if let url = Bundle.main.url(forResource: name, withExtension: ext) {
                return url
            }
        }
        return nil
    }
}

private extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(.sRGB,
                  red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255,
                  opacity: alpha)
    }
}

#Preview {
    AnswerVideoView(answer: "تعال معي")
}
