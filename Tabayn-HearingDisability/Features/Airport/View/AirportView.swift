import SwiftUI

struct AirportView: View {
    private let onContinue: (ShowToStaffModel) -> Void
    @State private var viewModel: AirportViewModel
    @Environment(\.dismiss) private var dismiss
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)

    init(place: Place, onContinue: @escaping (ShowToStaffModel) -> Void = { _ in }) {
        self.onContinue = onContinue
        _viewModel = State(initialValue: AirportViewModel(place: place))
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView {
                LazyVGrid(columns: columns, spacing: 24) {
                    ForEach(viewModel.cards) { card in
                        SignCardView(
                            card: card,
                            isSelected: card.id == viewModel.selectedID,
                            onSelect: {
                                viewModel.select(card)
                                if let request = viewModel.selectedRequest {
                                    onContinue(request)
                                }
                            },
                            onFavorite: { viewModel.toggleFavorite(card) }
                        )
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 72)
                .padding(.bottom, 24)
            }
        }
        .background(Color(hex: 0xF3F7F6).ignoresSafeArea())
        .navigationBarBackButtonHidden()
    }

    private var header: some View {
        ZStack {
            Image(systemName: viewModel.place.icon)
                .font(.system(size: 34))
                .foregroundStyle(Color.teal3A)
                .frame(width: 200, height: 48)
                .background(.white, in: Capsule())
                .softShadow()
            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "chevron.right")
                        .foregroundStyle(Color.teal3A)
                        .frame(width: 48, height: 48)
                        .background(.white, in: Circle())
                        .softShadow()
                }
                Spacer()
            }
        }
        .padding(.horizontal, 24)
    }
}

#Preview {
    AirportView(place: .airport)
}
