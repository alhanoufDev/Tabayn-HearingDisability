//  Created by Miznah Almodaibri

import SwiftUI
import WidgetKit

struct AirportView: View {
    private let onContinue: (ShowToStaffModel) -> Void
    @State private var viewModel: AirportViewModel
    @State private var saved = FavoritesStore.load()   // المفضلة المحفوظة
    @Environment(\.dismiss) private var dismiss
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)

    init(place: Place, onContinue: @escaping (ShowToStaffModel) -> Void = { _ in }) {
        self.onContinue = onContinue
        _viewModel = State(initialValue: AirportViewModel(place: place))
    }

    var body: some View {
        let favorites = saved.compactMap { item in
            viewModel.cards.first { $0.videoName == item.video }
        }

        VStack(spacing: 0) {
            header

            if !favorites.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(alignment: .top, spacing: 12) {
                        ForEach(favorites) { card in
                            favoriteItem(card)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                }
                .environment(\.layoutDirection, .rightToLeft)

                Divider()
                    .padding(.horizontal, 24)
            }

            ScrollView {
                LazyVGrid(columns: columns, spacing: 24) {
                    ForEach(viewModel.cards) { card in
                        SignCardView(
                            card: card,
                            isSelected: card.id == viewModel.selectedID,
                            isFavorite: isFavorite(card),
                            onSelect: { open(card) },
                            onFavorite: { toggle(card) }
                        )
                    }
                }
                .environment(\.layoutDirection, .rightToLeft)
                .padding(.horizontal, 24)
                .padding(.vertical, 24)
            }
        }
        .background(Color(hex: 0xF3F7F6).ignoresSafeArea())
        .navigationBarBackButtonHidden()
        //  Created by Miznah Almodaibri

        .onAppear { saved = FavoritesStore.load() }
        .task { await refreshThumbnails() }
    }

    private func isFavorite(_ card: SignCard) -> Bool {
        saved.contains { $0.video == card.videoName }
    }

    private func question(for card: SignCard) -> String {
        Phrase.list(for: viewModel.place)
            .first { $0.video == card.videoName }?
            .request.question ?? ""
    }

    private func toggle(_ card: SignCard) {
        FavoritesStore.set(video: card.videoName,
                           question: question(for: card),
                           isFavorite: !isFavorite(card))
        withAnimation { saved = FavoritesStore.load() }
        //  Created by Miznah Almodaibri

        Task { await refreshThumbnails() }  // يحدث الويدجت
    }
    
    //  Created by Miznah Almodaibri

    private func refreshThumbnails() async {
        for item in FavoritesStore.load() {
            await FavoritesStore.saveThumbnail(video: item.video)
        }
        WidgetCenter.shared.reloadAllTimelines()
    }

    private func open(_ card: SignCard) {
        if card.id != viewModel.selectedID {
            viewModel.select(card)
        }
        if let request = viewModel.selectedRequest {
            onContinue(request)
        }
    }

    private func favoriteItem(_ card: SignCard) -> some View {
        Button { open(card) } label: {
            VStack(spacing: 6) {
                LoopingVideoView(name: card.videoName)
                    .frame(width: 72, height: 72)
                    .clipShape(Circle())
                    .allowsHitTesting(false)
                    .padding(3)
                    .overlay(Circle().stroke(Color.teal3A, lineWidth: 2))

                Text(question(for: card))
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
