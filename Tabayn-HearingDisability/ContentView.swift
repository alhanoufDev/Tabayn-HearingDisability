import SwiftUI
import Combine

// MARK: - Model

enum HomeCategory: String, CaseIterable, Identifiable {
    case shopping, airport, cafe, restaurant

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .shopping:   return "cart.fill"
        case .airport:    return "airplane"
        case .cafe:       return "cup.and.saucer.fill"
        case .restaurant: return "fork.knife"
        }
    }

    var title: String {
        switch self {
        case .shopping:   return "التسوق"
        case .airport:    return "المطار"
        case .cafe:       return "الكوفيه"
        case .restaurant: return "المطعم"
        }
    }
}

// MARK: - ViewModel

final class FirstPageViewModel: ObservableObject {
    let categories = HomeCategory.allCases
    @Published private(set) var selected: HomeCategory?

    func select(_ category: HomeCategory) {
        selected = category
        // هنا تضيفين الانتقال لشاشة المكان
    }
}

// MARK: - Views

struct FirstPage: View {
    @StateObject private var viewModel = FirstPageViewModel()

    private let designSize = CGSize(width: 402, height: 874)
    private let columns = [GridItem(.fixed(169), spacing: 16),
                           GridItem(.fixed(169))]

    var body: some View {
        GeometryReader { geo in
            let scale = min(geo.size.width / designSize.width,
                            geo.size.height / designSize.height)

            ZStack(alignment: .top) {
                GreetingMedallion()
                    .padding(.top, 90)

                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(viewModel.categories) { category in
                        CategoryTile(category: category) {
                            viewModel.select(category)
                        }
                    }
                }
                .frame(width: 354)
                .padding(.top, 368)
            }
            .frame(width: designSize.width, height: designSize.height, alignment: .top)
            .scaleEffect(scale)
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .background(Color.appBackground)
        .ignoresSafeArea()
        .environment(\.layoutDirection, .leftToRight)
    }
}

/// الدائرة العلوية. مكان المقطع فاضي حالياً.
struct GreetingMedallion: View {
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.ringOuter, lineWidth: 2)          // Center
                .frame(width: 236, height: 236)

            Circle()
                .strokeBorder(Color.ringInner, lineWidth: 1.5)  // Inside
                .frame(width: 210, height: 210)

            Circle()
                .fill(LinearGradient(colors: [.medallionTop, .medallionBottom],
                                     startPoint: .top, endPoint: .bottom))
                .frame(width: 184, height: 184)
                .shadow(color: .appShadow.opacity(0.10), radius: 8, y: 6)

            // ضعي VideoPlayer هنا لاحقاً
            Color.clear
                .frame(width: 184, height: 184)
                .clipShape(Circle())
        }
        .frame(width: 236, height: 236)
    }
}

struct CategoryTile: View {
    let category: HomeCategory
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(hex: 0xFAFAFC))
                    .overlay(RoundedRectangle(cornerRadius: 24)
                        .strokeBorder(.white, lineWidth: 1))
                    .shadow(color: .appShadow.opacity(0.08), radius: 10, y: 6)

                // Halo
                Circle()
                    .stroke(.white, lineWidth: 1.5)
                    .frame(width: 120, height: 120)

                // Icon Disc
                Circle()
                    .fill(.white)
                    .frame(width: 88, height: 88)
                    .shadow(color: .appShadow.opacity(0.15), radius: 5, y: 4)

                Image(systemName: category.icon)
                    .font(.system(size: 40))
                    .foregroundStyle(Color.appIcon)
            }
            .frame(width: 169, height: 144)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(category.title)
    }
}

// MARK: - Colors

extension Color {
    init(hex: UInt, opacity: Double = 1) {
        self.init(.sRGB,
                  red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255,
                  opacity: opacity)
    }

    // من Sketch
    static let appIcon = Color(hex: 0x0B626B)
    static let appShadow = Color(hex: 0x171717)

    // تقديرية من الصور، عدّليها بالكود الأصلي
    static let appBackground = Color(hex: 0xF2F2F7)
    static let ringOuter = Color(hex: 0xA6BCBC)
    static let ringInner = Color(hex: 0xC0D1D3)
    static let medallionTop = Color(hex: 0xFCF2D5)
    static let medallionBottom = Color(hex: 0xF4DA99)
}

#Preview {
    FirstPage()
}
