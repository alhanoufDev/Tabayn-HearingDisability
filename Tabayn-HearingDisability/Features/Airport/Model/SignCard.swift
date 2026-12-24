import Foundation

struct SignCard: Identifiable {
    let id = UUID()
    var videoName: String
    var request: ShowToStaffModel
    var isFavorite = false
}
