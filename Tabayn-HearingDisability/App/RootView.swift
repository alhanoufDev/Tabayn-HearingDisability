import SwiftUI

// كل وحدة تبدل سطر Text الخاص بشاشتها بالـ View حقها
struct RootView: View {
    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            // شاشة الأماكن
            Button("المطار") { path.append(.airport) }
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .airport: Text("المطار")
                    case .showToStaff: Text("اعرض للموظف")
                    case .staffReply: Text("رد الموظف")
                    }
                }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}
