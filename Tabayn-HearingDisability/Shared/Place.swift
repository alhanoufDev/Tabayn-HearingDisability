//
//  Place.swift
//  Tabayn-HearingDisability
//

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
