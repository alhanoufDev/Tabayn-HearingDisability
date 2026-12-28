//
//  ShowToStaffViewModel.swift
//  Tabayn-HearingDisability
//
//  Created by Alhanouf Sultan on 15/07/1448 AH.
//

import Observation

@Observable
final class ShowToStaffViewModel {
    let request: ShowToStaffModel
    private(set) var selectedIndex: Int?

    var selectedAnswer: String? { selectedIndex.map { request.answers[$0] } }

    init(request: ShowToStaffModel) { self.request = request }

    func select(_ index: Int) { selectedIndex = index }
}
