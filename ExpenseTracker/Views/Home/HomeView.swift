//
//  HomeView.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Query private var expenses: [Expense]
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Total Spent This Month")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text(totalThisMonth, format: .currency(code: "KES"))
                            .font(.system(size: 40,weight: .bold))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.blue.gradient)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal)

                    HStack(spacing: 12){
                        StatCard(
                            title: "Today",
                            amount: totalToday,
                            icon: "calendar",
                            color: .green
                        )

                        StatCard(
                            title: "This Week",
                            amount: totalThisWeek,
                            icon: "calender.badge.clock",
                            color: .orange
                        )

                    }
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 12) {
                        Text(" Recent Expenses")
                            .font(.headline)
                            .padding(.horizontal)

                        if recentExpenses.isEmpty {
                            ContentUnavailableView(
                                "No Expenses Yet",
                                systemImage: "tray",
                                description: Text("Start tracking by adding your first expense")
                            )
                            .frame(height: 200)
                        } else {
                            ForEach(recentExpenses) { expense in
                                ExpenseRowView(expense: expense)
                                    .padding(.horizontal)
                            }
                        }
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Dashboard")
        }
    }

    private var totalThisMonth: Decimal {
         let calendar = Calendar.current
         let now = Date()
         return expenses
             .filter { calendar.isDate($0.date, equalTo: now, toGranularity: .month) }
             .reduce(0) { $0 + $1.amount }
     }

     private var totalToday: Decimal {
         let calendar = Calendar.current
         let now = Date()
         return expenses
             .filter { calendar.isDate($0.date, inSameDayAs: now) }
             .reduce(0) { $0 + $1.amount }
     }

     private var totalThisWeek: Decimal {
         let calendar = Calendar.current
         let now = Date()
         return expenses
             .filter { calendar.isDate($0.date, equalTo: now, toGranularity: .weekOfYear) }
             .reduce(0) { $0 + $1.amount }
     }

     private var recentExpenses: [Expense] {
         expenses
             .sorted { $0.date > $1.date }
             .prefix(5)
             .map { $0 }
     }
}

#Preview {
    HomeView()
        .modelContainer(for: [Expense.self], inMemory: true)
}
