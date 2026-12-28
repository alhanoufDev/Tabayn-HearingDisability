import Foundation

/// يربط نص رد الموظف باسم مقطع الإشارة
enum AnswerVideo {

    /// النص (كما يظهر في answers) ← اسم الملف بعد إعادة التسمية
    static let names: [String: String] = [
        // الوقت
        "الان": "ans_now",
        "بعد ربع ساعة": "ans_quarter_hour",
        "بعد نصف ساعة": "ans_half_hour",
        "بعد ساعة": "ans_after_hour",
        "ساعة": "ans_hour",
        "دقيقه": "ans_minute",
        "يحتاج وقت اضافي": "ans_need_more_time",
        "بعد خمس دقايق": "ans_five_minutes",
        "بعد عشر دقايق": "ans_ten_minutes",

        // نعم / لا / التوفر
        "نعم": "ans_yes",
        "لا": "ans_no",
        "متوفر": "ans_available",
        "غير متوفر": "ans_not_available",
        "لم يتم التحديد": "ans_not_decided",

        // توجيه
        "تعال معي": "ans_come_with_me",
        "امسح رمز QR": "ans_scan_qr",
        "إلى اليسار": "ans_left",
        "إلى اليمين": "ans_right",
        "في الأعلى": "ans_up",
        "في الأسفل": "ans_down",
        "أرني التذكرة": "ans_show_ticket",

        // المشروبات
        "حار": "ans_hot",
        "بارد": "ans_cold",
        "حليب": "ans_milk",
        "شبكة": "ans_card",
               "كاش": "ans_cash"
    ]

    /// قاموس مطبَّع: يتجاهل الفرق بين أ/إ/آ و ة/ه و ى/ي والمسافات
    private static let normalized: [String: String] = {
        var result: [String: String] = [:]
        for (key, value) in names {
            result[normalize(key)] = value
        }
        return result
    }()

    /// اسم مقطع الرد، أو nil إذا ما فيه مقطع له
    static func video(for answer: String) -> String? {
        normalized[normalize(answer)]
    }

    private static func normalize(_ text: String) -> String {
        text.applyingTransform(.stripDiacritics, reverse: false)?
            .replacingOccurrences(of: "أ", with: "ا")
            .replacingOccurrences(of: "إ", with: "ا")
            .replacingOccurrences(of: "آ", with: "ا")
            .replacingOccurrences(of: "ة", with: "ه")
            .replacingOccurrences(of: "ى", with: "ي")
            .replacingOccurrences(of: " ", with: "")
            .lowercased() ?? text
    }
}
