import SwiftUI

struct SignCardView: View {
    let card: SignCard
    let isSelected: Bool
    let onSelect: () -> Void
    let onFavorite: () -> Void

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
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color(hex: 0xE1E9E8), lineWidth: 1)
                )
                .softShadow()
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        // النجمة زر مستقل فوق البطاقة (يسار أعلى)
        .overlay(alignment: .topTrailing) {
            Button(action: onFavorite) {
                Image(systemName: card.isFavorite ? "star.fill" : "star")
                    .foregroundStyle(Color(hex: 0xAC5030))
                    .frame(width: 32, height: 32)
                    .background(.white, in: Circle())
                    .softShadow()
            }
            .buttonStyle(.plain)
            .padding(12)
            .accessibilityLabel(card.isFavorite ? "إزالة من المفضلة" : "إضافة للمفضلة")
        }
    }
}
