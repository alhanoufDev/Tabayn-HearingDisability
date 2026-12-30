//  Created by Miznah Almodaibri

import SwiftUI

extension View {
    // زجاج لأي شكل: بطاقة، دائرة، كبسولة
    func appGlass<S: Shape>(_ shape: S, selected: Bool = false) -> some View {
        glassEffect(
            selected ? .regular.tint(Color.teal3A.opacity(0.45)).interactive()
                     : .regular.interactive(),
            in: shape
        )
    }
}

// خلفية ملونة هادية عشان الزجاج يبان
struct GlassBackground: View {
    var body: some View {
        LinearGradient(
            colors: [Color.teal3A.opacity(0.30), .white, Color(hex: 0xF8D88F).opacity(0.45)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}
