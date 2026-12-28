//
//  ShowToStaffModel.swift
//  Tabayn-HearingDisability
//
//  Created by Alhanouf Sultan on 15/07/1448 AH.
//

struct ShowToStaffModel: Hashable {
    let question: String
    let answers: [String]

    static let gate = ShowToStaffModel(
        question: "أين بوابتي؟",
        answers: ["إلى اليسار", "إلى اليمين", "في الأعلى", "في الأسفل", "أرني التذكرة"])
}
