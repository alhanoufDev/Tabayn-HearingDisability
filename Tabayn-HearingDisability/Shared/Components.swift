import SwiftUI

/// زر الرجوع الدائري
struct BackButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button { dismiss() } label: {
            Image(systemName: "chevron.right")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.teal3A)
                .frame(width: 48, height: 48)
                .background(.white, in: Circle())
                .softShadow()
        }
        .accessibilityLabel("رجوع")
    }
}

/// الزر الكبير: استمرار، أرسل الرد، فهمت
struct AppButton: View {
    let title: String
    let icon: String
    var isPrimary = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(isPrimary ? .white : Color.teal3A)
                .frame(maxWidth: .infinity, minHeight: 56)
                .background(isPrimary ? Color.teal3A : .white, in: Capsule())
                .overlay(alignment: .trailing) {
                    Image(systemName: icon)
                        .foregroundStyle(Color.teal3A)
                        .frame(width: 40, height: 40)
                        .background(.white, in: Circle())
                        .padding(.trailing, 8)
                }
                .softShadow()
        }
    }
}
