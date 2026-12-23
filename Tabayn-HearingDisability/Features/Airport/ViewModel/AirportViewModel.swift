import Foundation
import Observation

// ViewModel
@Observable
final class AirportViewModel {
    private(set) var cards: [SignCard] = (0..<6).map {
        SignCard(videoName: "sign\($0 + 1)", isFavorite: $0 < 2)
    }
    private(set) var selectedID: SignCard.ID?

    var selectedCard: SignCard? { cards.first { $0.id == selectedID } }

    func select(_ card: SignCard) {
        selectedID = card.id
    }

    func toggleFavorite(_ card: SignCard) {
        guard let index = cards.firstIndex(where: { $0.id == card.id }) else { return }
        cards[index].isFavorite.toggle()
    }

    func continueTapped() {
        guard let card = selectedCard else { return }
        // TODO: انتقل للشاشة التالية
        print("Selected:", card.id)
    }
}
