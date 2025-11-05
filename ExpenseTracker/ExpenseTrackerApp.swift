//
//  ExpenseTrackerApp.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI

@main
struct ExpenseTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Expense.self, Budget.self])
    }
}
