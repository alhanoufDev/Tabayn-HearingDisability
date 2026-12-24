//
//  Phrases.swift
//  Tabayn-HearingDisability
//
//  Created by Alhanouf Sultan on 15/07/1448 AH.
//

struct Phrase {
    let video: String
    let request: ShowToStaffModel

    static func list(for place: Place) -> [Phrase] {
        switch place {
        case .airport: [
            Phrase(video: "airport1", request: .gate),
            Phrase(video: "airport2", request: .init(
                question: "أين دورة المياه؟",
                answers: ["إلى اليسار", "إلى اليمين", "في الأمام"]))
        ]
        case .cafe, .market, .restaurant: []
        }
    }
}
