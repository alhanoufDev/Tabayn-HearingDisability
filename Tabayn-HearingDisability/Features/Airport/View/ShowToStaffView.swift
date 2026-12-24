//
//  ShowToStaffView.swift
//  Tabayn-HearingDisability
//
//  Created by Alhanouf Sultan on 15/07/1448 AH.
//

import SwiftUI

struct ShowToStaffView: View {
    @State private var viewModel: ShowToStaffViewModel
    @Environment(\.dismiss) private var dismiss
    private let onSend: (String) -> Void

    private let teal = Color(hex: 0x0B626B)
    private let ink = Color(hex: 0x0B4F57)
    private let soft = Color(hex: 0x1C1C1E, alpha: 0.09)

    init(request: ShowToStaffModel = .gate, onSend: @escaping (String) -> Void = { _ in }) {
        _viewModel = State(initialValue: ShowToStaffViewModel(request: request))
        self.onSend = onSend
    }

    var body: some View {
        VStack(spacing: 0) {
            backButton.padding(.top, 2)
            notice.padding(.top, 16)

            Text(viewModel.request.question)
                .font(.custom("GeezaPro-Bold", size: 22))
                .foregroundStyle(ink)
                .frame(maxWidth: .infinity, minHeight: 28, alignment: .leading)
                .padding(.top, 24)

            ScrollView {
                VStack(spacing: 8) {
                    ForEach(viewModel.request.answers.indices, id: \.self) { answerRow($0) }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
            }
            .padding(.horizontal, -24)
            .padding(.top, 8)

            if viewModel.selectedAnswer != nil {
                sendButton.padding(.bottom, 6)
            }
        }
        .padding(.horizontal, 24)
        .background(Color(hex: 0xF2F2F7).ignoresSafeArea())
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.light)
        .toolbar(.hidden, for: .navigationBar)
    }

    // Back button
    private var backButton: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.backward")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(teal)
                    .frame(width: 48, height: 48)
                    .background(Circle().fill(.white.opacity(0.65)).shadow(color: soft, radius: 9, y: 6))
                    .overlay(Circle().strokeBorder(.white, lineWidth: 1))
            }
            .accessibilityLabel("رجوع")
            Spacer()
        }
    }

    // "I am deaf" card
    private var notice: some View {
        HStack(spacing: 16) {
            Image(systemName: "hand.wave.fill")
                .font(.system(size: 20, weight: .medium))
                .foregroundStyle(teal)
                .frame(width: 52, height: 52)
                .background(Circle().fill(.white).shadow(color: soft, radius: 9, y: 6))
                .accessibilityHidden(true)

            Text("أهلاً، أنا أصم\nمن فضلك ساعدني")
                .font(.custom("GeezaPro", size: 18))
                .foregroundStyle(ink)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .frame(height: 80)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(LinearGradient(colors: [Color(hex: 0xFFEDC2), Color(hex: 0xF8D88F)],
                                     startPoint: .top, endPoint: .bottom))
                .shadow(color: Color(hex: 0x0B2B30, alpha: 0.1), radius: 12, y: 8)
        )
    }

    // One answer button
    private func answerRow(_ index: Int) -> some View {
        let isSelected = viewModel.selectedIndex == index
        return Button { viewModel.select(index) } label: {
            Text(viewModel.request.answers[index])
                .font(.custom("GeezaPro", size: 18))
                .foregroundStyle(ink)
                .frame(maxWidth: .infinity, minHeight: 56)
                .background(
                    Capsule()
                        .fill(isSelected ? teal.opacity(0.16) : .white.opacity(0.65))
                        .shadow(color: soft, radius: 9, y: 6)
                )
                .overlay(Capsule().strokeBorder(isSelected ? teal : .white,
                                                lineWidth: isSelected ? 2 : 1))
                .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    // Send reply button
    private var sendButton: some View {
        Button {
            if let answer = viewModel.selectedAnswer { onSend(answer) }
        } label: {
            ZStack {
                Text("أرسل الرد")
                    .font(.custom("GeezaPro-Bold", size: 18))
                    .foregroundStyle(.white)

                HStack {
                    Spacer()
                    Image(systemName: "paperplane.fill")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(teal)
                        .frame(width: 40, height: 40)
                        .background(Circle().fill(.white))
                }
                .padding(.trailing, 8)
            }
            .frame(height: 56)
            .background(Capsule().fill(teal.opacity(0.9))
                .shadow(color: ink.opacity(0.25), radius: 9, y: 6))
        }
        .buttonStyle(.plain)
    }
}

private extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(.sRGB,
                  red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255,
                  opacity: alpha)
    }
}

#Preview {
    ShowToStaffView()
}
