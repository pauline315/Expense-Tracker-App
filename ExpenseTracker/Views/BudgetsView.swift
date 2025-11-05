//
//  BudgetsView.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI

struct BudgetsView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Image(systemName: "target")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary)
                Text("Budgets Coming Soon")
                    .font(.title2)
                    .padding()
            }
            .navigationTitle("Budgets")
        }
    }
}

#Preview {
    BudgetsView()
}
