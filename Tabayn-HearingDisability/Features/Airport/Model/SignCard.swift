import Foundation

// Model
struct SignCard: Identifiable {
    let id = UUID()
    var videoName: String
    var isFavorite = false
}
