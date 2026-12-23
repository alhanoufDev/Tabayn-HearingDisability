import SwiftUI
import Combine

// MARK: - Model

struct StaffReply {
    let title: String
    let videoName: String?   // اسم المقطع لاحقاً
}

// MARK: - ViewModel

final class ReplyViewModel: ObservableObject {
    @Published private(set) var reply = StaffReply(title: "رد الموظف", videoName: nil)
    @Published private(set) var replayCount = 0
    @Published private(set) var isUnderstood = false

    func replay() {
        replayCount += 1      // أعيدي تشغيل المقطع هنا
    }

    func askAnotherQuestion() {
        // الانتقال لشاشة الأسئلة
    }

    func confirmUnderstood() {
        isUnderstood = true
    }
}

// MARK: - View

struct ReplyView: View {
    @StateObject private var viewModel = ReplyViewModel()
    @Environment(\.dismiss) private var dismiss

    private let designSize = CGSize(width: 402, height: 874)

    var body: some View {
        GeometryReader { geo in
            let scale = min(geo.size.width / designSize.width,
                            geo.size.height / designSize.height)

            ZStack(alignment: .topLeading) {
                // العنوان: ينتهي عند x = 314
                Text(viewModel.reply.title)
                    .font(.system(size: 26, weight: .bold))
                    .foregroundStyle(Color(hex: 0x1C1C1E))
                    .frame(width: 290, height: 48, alignment: .trailing)
                    .offset(x: 24, y: 64)

                // زر الرجوع 48×48
                CircleButton(symbol: "chevron.right", fillOpacity: 0.65,
                             label: "رجوع") { dismiss() }
                    .offset(x: 330, y: 64)

                // مكان المقطع 354×380
                VideoCard()
                    .offset(x: 24, y: 128)

                // زر الإعادة 48×48
                CircleButton(symbol: "arrow.counterclockwise", fillOpacity: 1,
                             label: "إعادة المقطع") { viewModel.replay() }
                    .offset(x: 314, y: 144)

                // اسأل سؤال آخر 354×56
                ActionButton(title: "اسأل سؤال آخر",
                             symbol: "questionmark.bubble.fill",
                             isPrimary: false) { viewModel.askAnotherQuestion() }
                    .offset(x: 24, y: 706)

                // فهمت 354×56
                ActionButton(title: "فهمت",
                             symbol: "hand.thumbsup.fill",
                             isPrimary: true) { viewModel.confirmUnderstood() }
                    .offset(x: 24, y: 778)
            }
            .frame(width: designSize.width, height: designSize.height, alignment: .topLeading)
            .scaleEffect(scale)
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .background(Color.appBackground)
        .ignoresSafeArea()
        .environment(\.layoutDirection, .leftToRight)
        .toolbar(.hidden, for: .navigationBar)
    }
}

// MARK: - Components

struct VideoCard: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(hex: 0x679398), Color(hex: 0x4A7A7F)],
                           startPoint: .top, endPoint: .bottom)

            Circle()
                .fill(Color(hex: 0xE7C579, opacity: 0.18))
                .frame(width: 322, height: 322)

            Circle()
                .fill(Color(hex: 0xE7C579, opacity: 0.18))
                .frame(width: 244, height: 244)

            // ضعي VideoPlayer هنا لاحقاً
        }
        .frame(width: 354, height: 380)
        .clipShape(RoundedRectangle(cornerRadius: 32))
    }
}

struct CircleButton: View {
    let symbol: String
    let fillOpacity: Double
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(Color.appIcon)
                .frame(width: 48, height: 48)
                .background(Circle().fill(.white.opacity(fillOpacity)))
                .overlay(Circle().strokeBorder(.white, lineWidth: 1))
                .shadow(color: Color(hex: 0x1C1C1E, opacity: 0.09), radius: 10, y: 4)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

struct ActionButton: View {
    let title: String
    let symbol: String
    let isPrimary: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(isPrimary ? Color(hex: 0x3A6F78) : Color(hex: 0xFAFAFC))
                    .shadow(color: Color(hex: 0x1C1C1E, opacity: 0.09), radius: 10, y: 5)

                Text(title)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(isPrimary ? Color.white : Color.appIcon)
                    .frame(maxWidth: .infinity)

                Image(systemName: symbol)
                    .font(.system(size: 20))
                    .foregroundStyle(Color.appIcon)
                    .frame(width: 40, height: 40)
                    .background(Circle().fill(.white))
                    .padding(.leading, 8)
            }
            .frame(width: 354, height: 56)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
    }
}

#Preview {
    ReplyView()
}
