//
//  PaymentMethod.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import Foundation

enum PaymentMethod: String, Codable, CaseIterable {
    case cash = "Cash"
    case card = "Card"
    case mobileMoney = "Mobile Money"
    case bankTransfer = "Bank Transfer"

    var icon: String {
        switch self {
        case .cash: return "banknote"
        case .card: return "creditcard"
        case .mobileMoney: return "phone.fill"
        case .bankTransfer: return "building.columns"
        }
    }
}
