import SwiftUI

struct RootView: View {
    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 20) {
                Button("المطار") { path.append(.phrases(.airport)) }
                Button("المقهى") { path.append(.phrases(.cafe)) }
                Button("المطعم") { path.append(.phrases(.restaurant)) }
                Button("التسوق") { path.append(.phrases(.market)) }
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .phrases(let place): AirportView(place: place)
                case .showToStaff: Text("اعرض للموظف")
                case .staffReply: Text("رد الموظف")
                }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}
#Preview {
    RootView()
}
