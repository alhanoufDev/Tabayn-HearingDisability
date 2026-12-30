
//  Created by Miznah Almodaibri

import Foundation

nonisolated struct FavoriteQuestion: Codable, Identifiable {
    let video: String
    let question: String
    var id: String { video }
    var url: URL { URL(string: "tabayn://ask?video=\(video)")! }
}

nonisolated enum FavoritesStore {
    private static let defaults = UserDefaults(suiteName: "group.com.miznah.tabayn")

    static func load() -> [FavoriteQuestion] {
        guard let data = defaults?.data(forKey: "favorites") else { return [] }
        return (try? JSONDecoder().decode([FavoriteQuestion].self, from: data)) ?? []
    }

    static func set(video: String, question: String, isFavorite: Bool) {
        var list = load().filter { $0.video != video }
        if isFavorite {
            list.insert(FavoriteQuestion(video: video, question: question), at: 0)
        }
        defaults?.set(try? JSONEncoder().encode(list), forKey: "favorites")
    }
    
}
//  Created by Miznah Almodaibri

import AVFoundation
import UIKit

extension FavoritesStore {
    static func imageURL(_ video: String) -> URL? {
        FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: "group.com.miznah.tabayn")?
            .appendingPathComponent("\(video).jpg")
    }

    // ياخذ صورة من الفيديو ويحفظها للويدجت
    static func saveThumbnail(video: String) async {
        guard let source = Bundle.main.url(forResource: video, withExtension: "mp4")
                ?? Bundle.main.url(forResource: video, withExtension: "mov"),
              let target = imageURL(video) else { return }

        let generator = AVAssetImageGenerator(asset: AVURLAsset(url: source))
        generator.appliesPreferredTrackTransform = true
        generator.maximumSize = CGSize(width: 400, height: 400)

        let time = CMTime(seconds: 1, preferredTimescale: 600)
        if let result = try? await generator.image(at: time) {
            try? UIImage(cgImage: result.image)
                .jpegData(compressionQuality: 0.8)?
                .write(to: target)
        }
    }
}
