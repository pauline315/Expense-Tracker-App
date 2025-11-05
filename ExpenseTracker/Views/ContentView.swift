//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            ExpensesListView()
                .tabItem {
                    Label("Expenses", systemImage: "list.bullet")
                }
            AnalyticsView()
                .tabItem {
                    Label("Analytics", systemImage: "chart.bar.fill")
                }
            BudgetsView()
                .tabItem {
                    Label("Budgets", systemImage: "target")
                }
        }
    }
}

#Preview {
    ContentView()
}

