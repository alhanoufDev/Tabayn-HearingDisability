import SwiftUI

struct RootView: View {
    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            CategoryView { place in path.append(.phrases(place)) }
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
