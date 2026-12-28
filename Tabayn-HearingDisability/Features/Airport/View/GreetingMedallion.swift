import SwiftUI

struct GreetingMedallion: View {
    var body: some View {
    
        ZStack {
            // الحلقات الخارجية
            Circle()
                .stroke(Color(hex: 0xA6BCBC), lineWidth: 2)
                .frame(width: 236, height: 236)
            Circle()
                .stroke(Color(hex: 0xC0D1D3), lineWidth: 1.5)
                .frame(width: 210, height: 210)

            // الدائرة الصفراء
            Circle()
                .fill(Color(hex: 0xF4DA99).gradient)
                .frame(width: 184, height: 184)
                .softShadow()

            // الفيديو داخل الدائرة
            LoopingVideoView(name: "welcome_greeting", fill: true)
                .frame(width: 184, height: 184)
                .clipShape(Circle())
        }
    }
}
