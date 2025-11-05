//
//  Expenses.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI
import SwiftData

@Model
final class Expense {
    var id: UUID
    var amount: Decimal
    var category: Category
    var date: Date
    var note: String
    var paymentMethod: PaymentMethod

    init(
        id: UUID = UUID(),
        amount: Decimal,
        category: Category,
        date: Date = Date(),
        note: String = "",
        paymentMethod: PaymentMethod = .cash
    ) {
        self.id = id
        self.amount = amount
        self.category = category
        self.date = date
        self.note = note
        self.paymentMethod = paymentMethod

    }
}
