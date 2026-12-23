//
//  ShowToStaffViewModel.swift
//  Tabayn-HearingDisability
//
//  Created by Retaj Abdullah on 14/07/1448 AH.
//

import Observation

@Observable
final class ShowToStaffViewModel {
    let request: ShowToStaffModel
    private(set) var selectedIndex = 0

    init(request: ShowToStaffModel = .gate) {
        self.request = request
    }

    // The answer the staff member picked
    var selectedAnswer: String? {
        request.answers.indices.contains(selectedIndex) ? request.answers[selectedIndex] : nil
    }

    // Called when an answer is tapped
    func select(_ index: Int) {
        selectedIndex = index
    }
}
