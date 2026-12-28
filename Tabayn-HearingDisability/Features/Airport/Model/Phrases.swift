struct Phrase {
    let video: String                 // مقطع سؤال الأصم (اسم الملف بدون الامتداد)
    let request: ShowToStaffModel     // السؤال المكتوب للموظف + ردوده

    static func list(for place: Place) -> [Phrase] {
        switch place {

        // MARK: - المطار
        case .airport: [
            Phrase(video: "airport1", request: .gate),
            Phrase(video: "airport_gate_where",
                   request: .init(question: "أين بوابة الرحلة؟",
                                  answers: ["تعال معي", "لم يتم التحديد"])),
            Phrase(video: "airport_boarding_when",
                   // متى وقت صعود الطائره
                   request: .init(question: "متى يبدأ الصعود؟",
                                  answers: ["الان", "بعد ربع ساعة", "بعد نصف ساعة", "بعد ساعة"])),
            Phrase(video: "airport_delay_ask",           // هل هناك تأخير للرحله
                   request: .init(question: "هل هناك تأخير للرحلة؟",
                                  answers: ["نعم", "لا", "لم يتم التحديد"]))
        ]

        // MARK: - الشوبينق
        case .market: [
            Phrase(video: "ask_is_available",            // هل هذا متوفر؟ (مشترك)
                   request: .init(question: "هل هذا متوفر؟",
                                  answers: ["متوفر", "غير متوفر"])),
            Phrase(video: "shop_size_available",         // هل هذا المقاس متوفر؟
                   request: .init(question: "هل هذا المقاس متوفر؟",
                                  answers: ["متوفر", "غير متوفر"])),
            Phrase(video: "shop_color_available",        // هل هذا اللون متوفر؟
                   request: .init(question: "هل هذا اللون متوفر؟",
                                  answers: ["متوفر", "غير متوفر"])),
            Phrase(video: "shop_other_size_color",       // هل يوجد مقاس او لون اخر
                   request: .init(question: "هل يوجد مقاس أو لون آخر؟",
                                  answers: ["متوفر", "غير متوفر"])),
            Phrase(video: "shop_exchange_available",     // هل متوفر استبدال؟
                   request: .init(question: "هل متوفر استبدال؟",
                                  answers: ["متوفر", "غير متوفر"])),
            Phrase(video: "shop_return_available",       // هل متوفر استرجاع؟
                   request: .init(question: "هل متوفر استرجاع؟",
                                  answers: ["متوفر", "غير متوفر"])),
            payPhrase
        ]

        // MARK: - الكافيه
        case .cafe: [
            Phrase(video: "cafe_want_coffee",            // اريد قهوه ⚠ الردود تخمين
                   request: .init(question: "أبي قهوة",
                                  answers: ["حار", "بارد", "حليب"])),
            Phrase(video: "cafe_prep_time",              // كم يستغرق وقت التحضير ⚠ الردود تخمين
                   request: .init(question: "كم يحتاج الطلب وقت؟",
                                  answers: ["دقيقه", "بعد خمس دقايق", "بعد عشر دقايق", "بعد ربع ساعة", "بعد نصف ساعة"])),
            payPhrase
        ]

        // MARK: - المطعم
        case .restaurant: [
            Phrase(video: "rest_want_dish",              // اريد هذا الطبق
                   request: .init(question: "أبي هذا الطبق",
                                  answers: ["متوفر", "غير متوفر", "يحتاج وقت اضافي"])),
            Phrase(video: "rest_want_water",             // أريد كأساً من الماء
                   request: .init(question: "أبي كأس ماء",
                                  answers: ["متوفر", "غير متوفر"])),
            Phrase(video: "ask_is_available",            // هل هذا متوفر؟ (مشترك)
                   request: .init(question: "هل هذا متوفر؟",
                                  answers: ["متوفر", "غير متوفر"])),
            Phrase(video: "rest_meal",                   // وجبة ⚠ تأكدي من معناها مع المترجم
                   request: .init(question: "أبي وجبة",
                                  answers: ["امسح رمز QR", "متوفر", "غير متوفر"])),
            payPhrase
        ]
        }
    }

    /// سؤال الدفع مشترك بين الأقسام الثلاثة (مقطع واحد)
    private static let payPhrase = Phrase(
        video: "pay_card_or_cash",                       // الدفع شبكه او كاش
        request: .init(question: "الدفع شبكة أو كاش؟",
                       answers: ["شبكة", "كاش"]))        // ⚠ ما عندكم مقاطع لهذي الردود
}
