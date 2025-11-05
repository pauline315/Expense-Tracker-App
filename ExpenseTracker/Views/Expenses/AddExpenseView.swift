//
//  AddExpenseView.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI
import SwiftData

struct AddExpenseView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var amount: String = ""
    @State private var category: Category = .food
    @State private var date: Date = Date()
    @State private var note: String = ""
    @State private var paymentMethod: PaymentMethod = .cash

    @FocusState private var isAmountFocused: Bool

    var body: some View {
        NavigationStack {
            Form {
                Section("Amount") {
                    HStack {
                        Text("KES")
                            .foregroundStyle(.secondary)
                        TextField("0.00", text: $amount)
                            .keyboardType(.decimalPad)
                            .focused($isAmountFocused)
                            .font(.title2)
                    }
                }

                Section("Category") {
                    Picker("Category", selection: $category) {
                        ForEach(Category.allCases, id: \.self) { category in
                            Label(category.rawValue, systemImage: category.icon)
                                .tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                }

                Section("Details") {
                    DatePicker("Date", selection: $date, displayedComponents: .date)

                    Picker("Payment Method", selection: $paymentMethod) {
                        ForEach(PaymentMethod.allCases, id: \.self) { method in
                            Label(method.rawValue, systemImage: method.icon)
                                .tag(method)
                        }
                    }

                    TextField("Note (optional)", text: $note, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("New Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveExpense()
                    }
                    .disabled(!isValidAmount)
                }
            }
            .onAppear {
                isAmountFocused = true
            }
        }
    }

    private var isValidAmount: Bool {
        guard let value = Decimal(string: amount), value > 0 else {
            return false
        }
        return true
    }

    private func saveExpense() {
        guard let amountValue = Decimal(string: amount) else { return }

        let expense = Expense(
            amount: amountValue,
            category: category,
            date: date,
            note: note,
            paymentMethod: paymentMethod
        )

        modelContext.insert(expense)
        dismiss()
    }
}

#Preview {
    AddExpenseView()
        .modelContainer(for: [Expense.self], inMemory: true)
}
