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
            Phrase(video: "WhereIsMyGate", request: .init(
                question: "أين بوابتي؟",
                answers: ["تعال معي", "لم يتم التحديد"])),
            Phrase(video: "WhenIsBoarding", request: .init(
                question: "متى يبدأ الصعود؟",
                answers: ["الان", "بعد ربع ساعة", "بعد نصف ساعة", "بعد ساعة"])),
            Phrase(video: "IsTheFlightDelayed", request: .init(
                question: "هل هناك تأخير للرحلة؟",
                answers: ["نعم", "لا", "لم يتم التحديد"]))
        ]
        case .cafe: [
            Phrase(video: "IWantCoffee", request: .init(
                question: "أبي قهوة",
                answers: ["حار", "بارد", "حليب"])),
            Phrase(video: "HowLongDoesItTake", request: .init(
                question: "كم يحتاج الطلب وقت؟",
                answers: ["دقيقة", "بعد ربع ساعة", "بعد نصف ساعة", "ساعة"]))
        ]
        case .restaurant: [
            Phrase(video: "IWantThisDish", request: .init(
                question: "أبي هذا الطبق",
                answers: ["نعم", "لا"])),
            Phrase(video: "Meal", request: .init(
                question: "أبي وجبة",
                answers: ["نعم", "لا"]))
        ]
        case .market: [
            Phrase(video: "IsThisSizeAvailable", request: .init(
                question: "هل هذا المقاس متوفر؟",
                answers: ["نعم", "لا"])),
            Phrase(video: "IsThisColorAvailable", request: .init(
                question: "هل هذا اللون متوفر؟",
                answers: ["نعم", "لا"])),
            Phrase(video: "IsReturnAvailable", request: .init(
                question: "هل متوفر استرجاع؟",
                answers: ["نعم", "لا"]))
        ]
        }
    }

    // فيديو كل رد
    static let answerVideos = [
        "تعال معي": "ComeWithMe",
        "لم يتم التحديد": "Unknown",
        "الان": "Now",
        "دقيقة": "OneMinute",
        "بعد ربع ساعة": "FifteenMinutes",
        "بعد نصف ساعة": "In30Minutes",
        "بعد ساعة": "InOneHour",
        "ساعة": "OneHour",
        "نعم": "Yes",
        "لا": "No",
        "حار": "Hot",
        "بارد": "Cold",
        "حليب": "Milk"
    ]
}
