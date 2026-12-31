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

            if !viewModel.favorites.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(alignment: .top, spacing: 12) {
                        ForEach(viewModel.favorites) { favoriteItem($0) }
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                }
                Divider().padding(.horizontal, 24)
            }

            ScrollView {
                LazyVGrid(columns: columns, spacing: 24) {
                    ForEach(viewModel.cards) { card in
                        SignCardView(
                            card: card,
                            isSelected: false,
                            onSelect: { onContinue(card.request) },
                            onFavorite: { withAnimation { viewModel.toggleFavorite(card) } }
                        )
                    }
                }
                .padding(24)
            }
        }
        .background(Color(hex: 0xF3F7F6).ignoresSafeArea())
        .navigationBarBackButtonHidden()
    }

    private func favoriteItem(_ card: SignCard) -> some View {
        Button { onContinue(card.request) } label: {
            VStack(spacing: 6) {
                LoopingVideoView(name: card.videoName, fills: true)
                    .frame(width: 72, height: 72)
                    .clipShape(Circle())
                    .allowsHitTesting(false)
                    .padding(3)
                    .overlay(Circle().stroke(Color.teal3A, lineWidth: 2))

                Text(card.request.question)
                    .font(.custom("GeezaPro", size: 11))
                    .foregroundStyle(Color.teal3A)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .frame(width: 84)
            }
        }
        .buttonStyle(.plain)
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
