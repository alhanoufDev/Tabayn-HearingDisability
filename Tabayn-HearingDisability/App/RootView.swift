//  Created by Miznah Almodaibri

import SwiftUI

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
    @Environment(\.dismiss) private var dismiss

    private let teal = Color(hex: 0x0B626B)
    private let shadowColor = Color(hex: 0x1C1C1E).opacity(0.09)

    var body: some View {
        VStack(spacing: 0) {
            backButton
            Spacer()

            if let name = AnswerVideo.video(for: answer) {
                AnswerPlayerView(name: name)
                    .aspectRatio(16/9, contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(.white)
                            .shadow(color: shadowColor, radius: 9, y: 6)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .strokeBorder(teal, lineWidth: 2)
                    )
            }

            Text(answer)
                .font(.custom("GeezaPro-Bold", size: 34))
                .foregroundStyle(teal)
                .padding(.top, 24)

            Spacer()
        }
        .padding(.horizontal, 24)
      

        .background(GlassBackground())
        .toolbar(.hidden, for: .navigationBar)
    }

    // نفس زر الرجوع في صفحة الموظف
    private var backButton: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.backward")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(teal)
                    .frame(width: 48, height: 48)
                    .background(Circle().fill(.white.opacity(0.65))
                        .shadow(color: shadowColor, radius: 9, y: 6))
                    .overlay(Circle().strokeBorder(.white, lineWidth: 1))
            }
            .accessibilityLabel("رجوع")
            Spacer()
        }
        .padding(.top, 2)
    }
}

#Preview {
    RootView()
}
