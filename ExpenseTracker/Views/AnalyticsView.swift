//
//  AnalyticsView.swift
//  ExpenseTracker
//
//  Created by Pauline Irungu on 05/11/2025.
//

import SwiftUI

struct AnalyticsView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Image(systemName: "chart.bar.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.secondary)
                Text("Analytics Coming Soon")
                    .font(.title2)
                    .padding()
            }
            .navigationTitle("Analytics")
        }
    }
}

#Preview {
    AnalyticsView()
}
