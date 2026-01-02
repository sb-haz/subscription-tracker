//
//  AnalyticsView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct AnalyticsView: View {
    @ObservedObject var store: SubscriptionStore
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Summary cards
                        VStack(spacing: 16) {
                            HStack(spacing: 16) {
                                StatCard(
                                    title: "Monthly",
                                    value: store.formatPrice(store.totalMonthlyCost),
                                    color: .blue
                                )
                                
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
                        .padding(.top, 20)
                        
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
        .background(Color(red: 0.15, green: 0.15, blue: 0.15))
        .cornerRadius(12)
    }
}

struct CategoryBreakdownView: View {
    @ObservedObject var store: SubscriptionStore
    
    private var categoryTotals: [String: Double] {
        Dictionary(grouping: store.activeSubscriptions, by: { $0.category })
            .mapValues { subscriptions in
                subscriptions.reduce(0) { $0 + $1.monthlyPrice }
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
        .background(Color(red: 0.15, green: 0.15, blue: 0.15))
        .cornerRadius(12)
    }
}

