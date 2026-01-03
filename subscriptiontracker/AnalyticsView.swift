//
//  AnalyticsView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI
import Charts

struct AnalyticsView: View {
    @ObservedObject var store: SubscriptionStore
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Spending chart at the top
                        if !store.activeSubscriptions.isEmpty {
                            MonthlySpendingChartView(store: store)
                                .padding(.top, 12)
                        }

                        // Display mode picker
                        Picker("Display Mode", selection: $store.analyticsDisplayMode) {
                            ForEach(AnalyticsDisplayMode.allCases, id: \.self) { mode in
                                Text(mode.rawValue).tag(mode)
                            }
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal, 20)

                        // Summary cards
                        VStack(spacing: 16) {
                            // Monthly or Yearly cost card (based on toggle)
                            if store.analyticsDisplayMode == .monthly {
                                StatCard(
                                    title: "Monthly",
                                    value: store.formatPrice(store.totalMonthlyCost),
                                    color: .purple
                                )
                            } else {
                                StatCard(
                                    title: "Yearly",
                                    value: store.formatPrice(store.totalYearlyCost),
                                    color: .purple
                                )
                            }

                            HStack(spacing: 16) {
                                StatCard(
                                    title: "Active",
                                    value: "\(store.activeSubscriptions.count)",
                                    color: .green
                                )

                                StatCard(
                                    title: "Cancelled",
                                    value: "\(store.subscriptions.filter { $0.isCancelled }.count)",
                                    color: .red
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 8)
                        
                        // Category breakdown
                        if !store.activeSubscriptions.isEmpty {
                            CategoryBreakdownView(store: store)
                        }

                        Spacer(minLength: 40)
                    }
                }
            }
            .preferredColorScheme(.dark)
            .navigationTitle("Analytics")
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
        .cornerRadius(12)
    }
}

struct CategoryBreakdownView: View {
    @ObservedObject var store: SubscriptionStore

    private var categoryTotals: [String: Double] {
        Dictionary(grouping: store.activeSubscriptions, by: { $0.category })
            .mapValues { subscriptions in
                if store.analyticsDisplayMode == .monthly {
                    subscriptions.reduce(0) { $0 + $1.monthlyPrice }
                } else {
                    subscriptions.reduce(0) { $0 + $1.yearlyPrice }
                }
            }
    }
    
    private var sortedCategories: [String] {
        categoryTotals.keys.sorted { category1, category2 in
            let total1 = categoryTotals[category1] ?? 0
            let total2 = categoryTotals[category2] ?? 0
            return total1 > total2
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("By Category")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 20)
            
            VStack(spacing: 12) {
                ForEach(sortedCategories, id: \.self) { category in
                    if let total = categoryTotals[category] {
                        CategoryRow(category: category, amount: total, store: store)
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct CategoryRow: View {
    let category: String
    let amount: Double
    @ObservedObject var store: SubscriptionStore

    var body: some View {
        HStack {
            Text(category)
                .font(.body)
                .foregroundColor(.white)
            Spacer()
            Text(store.formatPrice(amount))
                .font(.body)
                .fontWeight(.semibold)
                .foregroundColor(.white)
        }
        .padding(16)
        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
        .cornerRadius(12)
    }
}

struct MonthlySpendingChartView: View {
    @ObservedObject var store: SubscriptionStore

    var chartData: [MonthlySpendingData] {
        store.getMonthlySpendingHistory(months: 12)
    }

    private var chartColor: Color {
        switch store.planetTheme {
        case .sun:
            return Color(red: 1.0, green: 0.5, blue: 0.2)
        case .heart:
            return Color(red: 1.0, green: 0.3, blue: 0.5)
        case .moon:
            return Color(red: 0.6, green: 0.7, blue: 1.0)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Spending Trend")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 20)

            Chart(chartData) { dataPoint in
                LineMark(
                    x: .value("Month", dataPoint.month, unit: .month),
                    y: .value("Amount", dataPoint.amount)
                )
                .foregroundStyle(chartColor)
                .lineStyle(StrokeStyle(lineWidth: 3))

                AreaMark(
                    x: .value("Month", dataPoint.month, unit: .month),
                    y: .value("Amount", dataPoint.amount)
                )
                .foregroundStyle(
                    LinearGradient(
                        colors: [chartColor.opacity(0.3), chartColor.opacity(0.0)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            }
            .frame(height: 200)
            .chartXAxis {
                AxisMarks(values: .stride(by: .month, count: 2)) { value in
                    AxisValueLabel(format: .dateTime.month(.abbreviated))
                        .foregroundStyle(.gray)
                }
            }
            .chartYAxis {
                AxisMarks { value in
                    AxisValueLabel()
                        .foregroundStyle(.gray)
                }
            }
            .padding(20)
            .background(Color(red: 0.1, green: 0.1, blue: 0.1))
            .cornerRadius(12)
            .padding(.horizontal, 20)
        }
    }
}

