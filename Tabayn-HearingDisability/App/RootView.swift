import SwiftUI

struct RootView: View {
    @State private var path: [Route] = []

    var body: some View {
        
        NavigationStack(path: $path) {
            CategoryView { place in path.append(.phrases(place)) }
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .phrases(let place):
                        AirportView(place: place) { path.append(.showToStaff($0)) }
                    case .showToStaff(let request):
                        ShowToStaffView(request: request) { path.append(.staffReply($0)) }
                    case .staffReply(let answer):
                        Text(answer) // واجهة رد الموظف لاحقاً
                    }
                }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

#Preview {
    RootView()
}
