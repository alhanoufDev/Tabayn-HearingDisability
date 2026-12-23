//
//  ShowToStaffModel.swift
//  Tabayn-HearingDisability
//
//  Created by Retaj Abdullah on 14/07/1448 AH.
//

import Foundation

struct ShowToStaffModel {
    let question: String
    let answers: [String]

    // Current design screen
    static let gate = ShowToStaffModel(
        question: "أين بوابتي؟",
        answers: ["إلى اليسار", "إلى اليمين", "في الأعلى", "في الأسفل", "أرني التذكرة"]
    )

    // Coffee Shop
    static let coffee = [
        ShowToStaffModel(question: "أبي أطلب قهوة", answers: ["حارة", "باردة", "غير متوفرة"]),
        ShowToStaffModel(question: "وش الإضافات المتوفرة؟", answers: ["كراميل", "فانيلا", "شوت إسبريسو إضافي"]),
        ShowToStaffModel(question: "كم يحتاج وقت تجهيز الطلب؟", answers: ["١٥ د", "نصف ساعة"])
    ]

    // Airport
    static let airport = [
        ShowToStaffModel(question: "وين بوابة رحلتي؟", answers: ["لم يتم تحديد البوابة", "اتبعني"]),
        ShowToStaffModel(question: "متى يبدأ صعود الطائرة؟", answers: ["الآن", "خلال نصف ساعة", "بعد ساعة"]),
        ShowToStaffModel(question: "هل تغيرت بوابة الرحلة؟", answers: ["نعم، بوريك البوابة الجديدة", "لا، نفس البوابة"]),
        ShowToStaffModel(question: "هل تأخرت الرحلة؟", answers: ["نعم", "لا، في موعدها", "لم يتم تحديد الموعد الجديد"]),
        ShowToStaffModel(question: "وين كاونتر تسجيل الدخول؟", answers: ["يمين", "يسار", "قدام", "اتبعني"])
    ]

    // Restaurant
    static let restaurant = [
        ShowToStaffModel(question: "ممكن المنيو؟", answers: ["امسح رمز QR"]),
        ShowToStaffModel(question: "أبي أطلب هذا الطبق", answers: ["متوفر", "غير متوفر", "يحتاج وقت إضافي"]),
        ShowToStaffModel(question: "الحساب؟", answers: [])
    ]

    // Shopping
    static let shopping = [
        ShowToStaffModel(question: "هل هذا المنتج متوفر؟", answers: ["متوفر", "غير متوفر"]),
        ShowToStaffModel(question: "هل يوجد مقاس أو لون آخر؟", answers: ["نعم، يوجد مقاس آخر", "نعم، يوجد لون آخر", "لا، غير متوفر"]),
        ShowToStaffModel(question: "هل يمكنني إرجاع المنتج أو استبداله؟", answers: ["نعم، يمكن الإرجاع والاستبدال", "الاستبدال فقط", "لا يمكن الإرجاع أو الاستبدال"])
    ]
}
