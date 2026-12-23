import SwiftUI

struct AirportView: View {
    @State private var viewModel = AirportViewModel()
    @Environment(\.dismiss) private var dismiss

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 2)

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView {
                LazyVGrid(columns: columns, spacing: 24) {
                    ForEach(viewModel.cards) { card in
                        SignCardView(
                            card: card,
                            isSelected: card.id == viewModel.selectedID,
                            onSelect: { viewModel.select(card) },
                            onFavorite: { viewModel.toggleFavorite(card) }
                        )
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 72)
                .padding(.bottom, 24)
            }
            .scrollIndicators(.hidden)
            continueButton
        }
        .background(Color(hex: 0xF3F7F6).ignoresSafeArea())
        .navigationBarBackButtonHidden()
    }

    private var header: some View {
        ZStack {
            Image(systemName: "airplane")
                .font(.system(size: 34))
                .foregroundStyle(Color.teal3A)
                .frame(width: 200, height: 48)
                .background(.white, in: Capsule())
                .softShadow()
                .accessibilityLabel("المطار")

            HStack {
                // في RTL أول عنصر يكون على اليمين
                Button { dismiss() } label: {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Color.teal3A)
                        .frame(width: 48, height: 48)
                        .background(.white, in: Circle())
                        .softShadow()
                }
                .accessibilityLabel("رجوع")
                Spacer()
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 2)
    }

    private var continueButton: some View {
        Button(action: viewModel.continueTapped) {
            Text("استمـــرار")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, minHeight: 56)
                .background(Color.teal3A, in: Capsule())
                .overlay(alignment: .trailing) { // يسار الشاشة
                    Image(systemName: "arrow.left")
                        .font(.system(size: 18, weight: .heavy))
                        .foregroundStyle(Color.teal3A)
                        .frame(width: 40, height: 40)
                        .background(.white, in: Circle())
                        .padding(.trailing, 8)
                }
                .softShadow()
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 8)
    }
}

#Preview {
    AirportView()
}
