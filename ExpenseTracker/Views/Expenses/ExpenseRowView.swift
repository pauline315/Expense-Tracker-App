//
//  ExpenseRowView.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI

struct ExpenseRowView: View {
    let expense: Expense

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(expense.category.color.opacity(0.2))
                .frame(width: 44, height: 44)
                .overlay {
                    Image(systemName: expense.category.icon)
                        .foregroundStyle(expense.category.color)
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(expense.category.rawValue)
                    .font(.headline)

                if !expense.note.isEmpty {
                    Text(expense.note)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }

                Text(expense.date, style: .date)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(expense.amount, format: .currency(code: "KES"))
                .font(.headline)
                .foregroundStyle(.primary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ExpenseRowView(
        expense: Expense(
            amount: 500,
            category: .food,
            note: "Lunch at restaurant"
        )
    )
    .padding()
}
