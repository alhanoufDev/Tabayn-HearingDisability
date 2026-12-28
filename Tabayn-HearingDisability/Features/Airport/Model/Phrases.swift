struct Phrase {
    let video: String
    let request: ShowToStaffModel

    static func list(for place: Place) -> [Phrase] {
        switch place {
        case .airport: [
            Phrase(video: "airport1", request: .gate),
            Phrase(video: "airport1", request: .gate),
            Phrase(video: "airport1", request: .gate),
            Phrase(video: "airport1", request: .gate),
            Phrase(video: "airport1", request: .gate),
            Phrase(video: "airport1", request: .gate),
            Phrase(video: "airport2", request: .init(
                question: "أين دورة المياه؟",
                answers: ["إلى اليسار", "إلى اليمين", "في الأمام"]))
        ]
        case .market: [
            Phrase(video: "shopping1", request: .gate),
            Phrase(video: "shopping1", request: .gate),
            Phrase(video: "shopping1", request: .gate),
            Phrase(video: "shopping1", request: .gate),
            Phrase(video: "shopping1", request: .gate),
            Phrase(video: "shopping1", request: .init(
                question: "كم السعر؟",
                answers: ["جواب ١", "جواب ٢", "جواب ٣"]))
        ]
        case .cafe: [
                    Phrase(video: "cafe1", request: .init(
                        question: "أبي المنيو",
                        answers: ["تفضل", "على الطاولة", "امسح الرمز"])),
                    Phrase(video: "cafe2", request: .init(
                        question: "وش ترشح لي؟",
                        answers: ["قهوة حارة", "قهوة باردة", "مشروب آخر"])),
                    Phrase(video: "cafe3", request: .init(
                        question: "أبي قهوة باردة",
                        answers: ["تمام", "غير متوفر"])),
                    Phrase(video: "cafe4", request: .init(
                        question: "أبي قهوة حارة",
                        answers: ["تمام", "غير متوفر"])),
                    Phrase(video: "cafe5", request: .init(
                        question: "وش الأحجام؟",
                        answers: ["صغير", "وسط", "كبير"])),
                    Phrase(video: "cafe6", request: .init(
                        question: "أبي الحساب",
                        answers: ["كاش", "شبكة", "أرني المبلغ"]))
                ]

                case .restaurant: [
                    Phrase(video: "restaurant1", request: .init(
                        question: "أبي المنيو",
                        answers: ["تفضل", "على الطاولة", "امسح الرمز"])),
                    Phrase(video: "restaurant2", request: .init(
                        question: "وش ترشح لي؟",
                        answers: ["هذا الطبق", "الأكثر طلباً", "أطباق اليوم"])),
                    Phrase(video: "restaurant3", request: .init(
                        question: "أبي هذا الطبق",
                        answers: ["تمام", "غير متوفر", "بديل"])),
                    Phrase(video: "restaurant4", request: .init(
                        question: "كم السعر؟",
                        answers: ["أرني السعر", "اسأل الكاشير"])),
                    Phrase(video: "restaurant5", request: .init(
                        question: "كم يحتاج الطلب وقت؟",
                        answers: ["٥ دقائق", "١٠ دقائق", "٢٠ دقيقة"])),
                    Phrase(video: "restaurant6", request: .init(
                        question: "أبي الحساب",
                        answers: ["كاش", "شبكة", "أرني المبلغ"]))
                ]
                }
            }
        }
