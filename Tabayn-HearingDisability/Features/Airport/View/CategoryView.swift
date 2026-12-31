import SwiftUI

struct CategoryView: View {
    let onSelect: (Place) -> Void
    private let viewModel = CategoryViewModel()
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)
    private let rings: [(size: CGFloat, color: UInt, width: CGFloat)] = [
        (236, 0xA6BCBC, 2),
        (210, 0xC0D1D3, 1.5)
    ]

    var body: some View {
        VStack(spacing: 40) {
            medallion
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(viewModel.places, id: \.self, content: tile)
            }
            Spacer()
        }
        .padding(24)
        .background(Color(hex: 0xF2F2F7).ignoresSafeArea())
        .environment(\.layoutDirection, .leftToRight)
    }

    private var medallion: some View {
        ZStack {
            ForEach(rings, id: \.size) { ring in
                Circle()
                    .stroke(Color(hex: ring.color), lineWidth: ring.width)
                    .frame(width: ring.size, height: ring.size)
            }

            Circle()
                .fill(Color(hex: 0xF4DA99).gradient)
                .frame(width: 184, height: 184)
                .overlay {
                    LoopingVideoView(name: "welcome")
                        .scaleEffect(1.8)          // يعبي الدائرة
                        .allowsHitTesting(false)
                }
                .clipShape(Circle())               // يقص الزايد
                .softShadow()
        }
    }

    private func tile(_ place: Place) -> some View {
        Button { onSelect(place) } label: {
            Image(systemName: place.icon)
                .font(.system(size: 40))
                .foregroundStyle(Color(hex: 0x0B626B))
                .frame(width: 88, height: 88)
                .background(.white, in: Circle())
                .softShadow()
                .frame(maxWidth: .infinity, minHeight: 144)
                .background(.white.opacity(0.7), in: RoundedRectangle(cornerRadius: 24))
                .softShadow()
        }
    }
}

#Preview {
    CategoryView { _ in }
}
