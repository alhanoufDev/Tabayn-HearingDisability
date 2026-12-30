//  Created by Miznah Almodaibri

import SwiftUI

struct SignCardView: View {
    let card: SignCard
    let isSelected: Bool
    let isFavorite: Bool
    let onSelect: () -> Void
    let onFavorite: () -> Void

    // يجيب السؤال من Phrases حسب اسم الفيديو
    private var question: String {
        [Place.airport, .market, .cafe, .restaurant]
            .flatMap { Phrase.list(for: $0) }
            .first { $0.video == card.videoName }?
            .request.question ?? ""
    }

    var body: some View {
        Button(action: onSelect) {
            LoopingVideoView(name: card.videoName)
                .frame(height: 200)
                .allowsHitTesting(false)
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .overlay(alignment: .bottom) {
                    Text(question)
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
            Button(action: onFavorite) {
                Image(systemName: isFavorite ? "star.fill" : "star")   // ← هذا السطر
                    .foregroundStyle(Color(hex: 0xAC5030))
                    .frame(width: 32, height: 32)
                    .glassEffect(.regular.interactive(), in: Circle())
            }
            .buttonStyle(.plain)
            .padding(12)
        }
    }
}
