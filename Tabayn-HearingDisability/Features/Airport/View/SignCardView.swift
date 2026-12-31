import SwiftUI

struct SignCardView: View {
    let card: SignCard
    let isSelected: Bool
    let onSelect: () -> Void
    let onFavorite: () -> Void
    @State private var isLifted = false

    var body: some View {
        Button(action: onSelect) {
            RoundedRectangle(cornerRadius: 24)
                .fill(isSelected ? Color.teal3A : .white)
                .frame(height: 200)
                .overlay(alignment: .bottom) {
                    LoopingVideoView(name: card.videoName)
                        .frame(height: 184)
                        .allowsHitTesting(false)
                }
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .softShadow()
        }
        .buttonStyle(.plain)
        .overlay(alignment: .topTrailing) {
            Button(action: liftAndMove) {
                Image(systemName: card.isFavorite ? "star.fill" : "star")
                    .foregroundStyle(Color(hex: 0xAC5030))
                    .frame(width: 32, height: 32)
                    .background(.white, in: Circle())
                    .softShadow()
            }
            .buttonStyle(.plain)
            .padding(12)
        }
        .scaleEffect(isLifted ? 1.08 : 1)
        .offset(y: isLifted ? -12 : 0)
        .shadow(color: .black.opacity(isLifted ? 0.2 : 0), radius: 16, y: 12)
        .zIndex(isLifted ? 1 : 0)
    }

    private func liftAndMove() {
        Task {
            withAnimation(.spring(duration: 0.25)) { isLifted = true }
            try? await Task.sleep(for: .seconds(0.25))
            withAnimation(.spring(duration: 0.6)) { onFavorite() }
            try? await Task.sleep(for: .seconds(0.6))
            withAnimation(.spring(duration: 0.3)) { isLifted = false }
        }
    }
}
