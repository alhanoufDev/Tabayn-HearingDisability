import Foundation
import Observation

@Observable
final class AirportViewModel {
    let place: Place
    private(set) var cards: [SignCard]
    private let key = "favorites"

    var favorites: [SignCard] { cards.filter(\.isFavorite) }

    init(place: Place) {
        self.place = place
        let saved = UserDefaults.standard.stringArray(forKey: "favorites") ?? []
        cards = Phrase.list(for: place).map {
            SignCard(videoName: $0.video, request: $0.request,
                     isFavorite: saved.contains($0.video))
        }
    }

    func toggleFavorite(_ card: SignCard) {
        guard let i = cards.firstIndex(where: { $0.id == card.id }) else { return }
        cards[i].isFavorite.toggle()

        var saved = UserDefaults.standard.stringArray(forKey: key) ?? []
        saved.removeAll { $0 == card.videoName }
        if cards[i].isFavorite { saved.append(card.videoName) }
        UserDefaults.standard.set(saved, forKey: key)
    }
}
