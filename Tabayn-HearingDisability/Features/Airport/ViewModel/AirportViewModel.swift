import Foundation
import Observation

@Observable
final class AirportViewModel {
    let place: Place
    private(set) var cards: [SignCard]
    private(set) var selectedID: SignCard.ID?

    init(place: Place) {
        self.place = place
        cards = (1...6).map {
            SignCard(videoName: "\(place.rawValue)\($0)", isFavorite: $0 <= 2)
        }
    }

    func select(_ card: SignCard) { selectedID = card.id }

    func toggleFavorite(_ card: SignCard) {
        guard let i = cards.firstIndex(where: { $0.id == card.id }) else { return }
        cards[i].isFavorite.toggle()
    }

    func continueTapped() {
        guard selectedID != nil else { return }
        print("Continue")
    }
}
