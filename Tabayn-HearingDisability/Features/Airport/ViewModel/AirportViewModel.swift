import Foundation
import Observation

@Observable
final class AirportViewModel {
    let place: Place
    private(set) var cards: [SignCard]
    private(set) var selectedID: SignCard.ID?

    // سؤال البطاقة المختارة
    var selectedRequest: ShowToStaffModel? {
        cards.first { $0.id == selectedID }?.request
    }

    init(place: Place) {
        self.place = place
        cards = Phrase.list(for: place).map {
            SignCard(videoName: $0.video, request: $0.request)
        }
    }

    func select(_ card: SignCard) { selectedID = card.id }

    func toggleFavorite(_ card: SignCard) {
        guard let i = cards.firstIndex(where: { $0.id == card.id }) else { return }
        cards[i].isFavorite.toggle()
    }
    var sortedCards: [SignCard] {
        cards.filter(\.isFavorite) + cards.filter { !$0.isFavorite }
    }
}
