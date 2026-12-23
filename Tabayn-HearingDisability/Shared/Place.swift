//
//  Place.swift
//  Tabayn-HearingDisability
//
//  Created by Alhanouf Sultan on 14/07/1448 AH.
//

enum Place: String {
    case airport, market, cafe, restaurant

    var icon: String {
        switch self {
        case .airport: "airplane"
        case .market: "cart.fill"
        case .cafe: "cup.and.saucer.fill"
        case .restaurant: "fork.knife"
        }
    }
}
