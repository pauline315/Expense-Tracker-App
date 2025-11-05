//
//  Budget.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI
import SwiftData

@Model
final class Budget {
    var id: UUID
    var category: Category
    var limit: Decimal
    var period: BudgetPeriod

    init(
        id: UUID = UUID(),
        category: Category,
        limit: Decimal,
        period: BudgetPeriod = .monthly
    ) {
        self.id = id
        self.category = category
        self.limit = limit
        self.period = period
    }
}
