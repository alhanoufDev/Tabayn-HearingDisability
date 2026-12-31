import SwiftUI

struct SignCardView: View {
    let card: SignCard
    let isSelected: Bool
    let onSelect: () -> Void
    let onFavorite: () -> Void
    @State private var isLifted = false

    var body: some View {
        Button(action: onSelect) {
            LoopingVideoView(name: card.videoName, fills: true)
                .frame(height: 200)
                .allowsHitTesting(false)
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .overlay(alignment: .bottom) {
                    Text(card.request.question)
                        .font(.custom("GeezaPro-Bold", size: 15))
                        .foregroundStyle(Color.teal3A)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .padding(.horizontal, 8)
                        .frame(maxWidth: .infinity, minHeight: 36)
                        .glassEffect(.regular, in: Capsule())
                        .padding(8)
                }
                .padding(8)
                .glassEffect(
                    isSelected ? .regular.tint(Color.teal3A.opacity(0.45)).interactive()
                               : .regular.interactive(),
                    in: RoundedRectangle(cornerRadius: 24)
                )
        }
        .buttonStyle(.plain)
        .overlay(alignment: .topTrailing) {
            Button(action: liftAndMove) {
                Image(systemName: card.isFavorite ? "star.fill" : "star")
                    .foregroundStyle(Color(hex: 0xAC5030))
                    .frame(width: 32, height: 32)
                    .glassEffect(.regular.interactive(), in: Circle())
            }
            .buttonStyle(.plain)
            .padding(12)
        }
        .scaleEffect(isLifted ? 1.08 : 1)
        .offset(y: isLifted ? -12 : 0)
        .zIndex(isLifted ? 1 : 0)
    }

    private func liftAndMove() {
        Task {
            withAnimation(.spring(duration: 0.25)) { isLifted = true }
            try? await Task.sleep(for: .seconds(0.25))
            withAnimation(.spring(duration: 0.6)) { onFavorite() }
            try? await Task.sleep(for: .seconds(0.3))
            withAnimation(.spring(duration: 0.3)) { isLifted = false }
        }
    }
}
