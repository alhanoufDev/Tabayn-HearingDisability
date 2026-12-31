import SwiftUI

struct RootView: View {
    @State private var path: [Route] = []

    var body: some View {
           NavigationStack(path: $path) {
               CategoryView { place in
                   path.append(.phrases(place))
               }
               .navigationDestination(for: Route.self) { route in
                   switch route {
                   case .phrases(let place):
                       AirportView(place: place) { request in
                           path.append(.showToStaff(request))
                       }
                   case .showToStaff(let request):
                       ShowToStaffView(request: request) { answer in
                           path.append(.staffReply(answer))
                       }
                   case .staffReply(let answer):
                       AnswerVideoView(answer: answer)
                   }
               }
           }
           .environment(\.layoutDirection, .rightToLeft)
       }
}

#Preview {
    RootView()
}
