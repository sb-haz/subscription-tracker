//
//  SubscriptionStore.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import Foundation
import SwiftUI
import Combine

enum SortOption: String, CaseIterable {
    case nextRenewal = "Next Renewal"
    case mostExpensive = "Most Expensive"
    case leastExpensive = "Least Expensive"
    case name = "Name"
}

class SubscriptionStore: ObservableObject {
    @Published var subscriptions: [Subscription] = []
    @Published var selectedCurrency: String = "USD"
    @Published var selectedCategory: String = ""
    @Published var sortOption: SortOption = .nextRenewal
    
    private let subscriptionsKey = "saved_subscriptions"
    private let currencyKey = "selected_currency"
    private let sortOptionKey = "sort_option"
    
    init() {
        loadSubscriptions()
        loadCurrency()
        loadSortOption()
        
        // Add temporary test data if no subscriptions exist
        if subscriptions.isEmpty {
            addTempData()
        }
    }
    
    private func addTempData() {
        let calendar = Calendar.current
        let today = Date()
        
        // YouTube Premium - Streaming
        let youtube = Subscription(
            name: "YouTube Premium",
            startDate: calendar.date(byAdding: .month, value: -3, to: today) ?? today,
            monthlyPrice: 6.04,
            category: "Streaming"
        )
        subscriptions.append(youtube)
        
        // VOXI - Other (mobile network)
        let voxi = Subscription(
            name: "VOXI",
            startDate: calendar.date(byAdding: .month, value: -6, to: today) ?? today,
            monthlyPrice: 10.00,
            category: "Other"
        )
        subscriptions.append(voxi)
        
        // Claude - Productivity
        let claude = Subscription(
            name: "Claude",
            startDate: calendar.date(byAdding: .month, value: -2, to: today) ?? today,
            monthlyPrice: 18.00,
            category: "Productivity"
        )
        subscriptions.append(claude)
        
        // Cursor - Software
        let cursor = Subscription(
            name: "Cursor",
            startDate: calendar.date(byAdding: .month, value: -1, to: today) ?? today,
            monthlyPrice: 20.00,
            category: "Software"
        )
        subscriptions.append(cursor)
        
        // iCloud - Cloud Storage
        let icloud = Subscription(
            name: "iCloud+",
            startDate: calendar.date(byAdding: .month, value: -12, to: today) ?? today,
            monthlyPrice: 2.99,
            category: "Cloud Storage"
        )
        subscriptions.append(icloud)
        
        saveSubscriptions()
    }
    
    func addSubscription(_ subscription: Subscription) {
        subscriptions.append(subscription)
        saveSubscriptions()
    }
    
    func deleteSubscription(at offsets: IndexSet) {
        subscriptions.remove(atOffsets: offsets)
        saveSubscriptions()
    }
    
    func deleteSubscription(id: UUID) {
        subscriptions.removeAll { $0.id == id }
        saveSubscriptions()
    }
    
    func updateSubscription(_ subscription: Subscription) {
        if let index = subscriptions.firstIndex(where: { $0.id == subscription.id }) {
            subscriptions[index] = subscription
            saveSubscriptions()
        }
    }
    
    func toggleCancelled(for subscription: Subscription) {
        if let index = subscriptions.firstIndex(where: { $0.id == subscription.id }) {
            subscriptions[index].isCancelled.toggle()
            saveSubscriptions()
        }
    }
    
    var totalYearlyCost: Double {
        filteredActiveSubscriptions.reduce(0) { $0 + $1.yearlyPrice }
    }
    
    var totalMonthlyCost: Double {
        filteredActiveSubscriptions.reduce(0) { $0 + $1.monthlyPrice }
    }
    
    private var filteredActiveSubscriptions: [Subscription] {
        var filtered = subscriptions.filter { !$0.isCancelled }
        
        // Apply category filter
        if !selectedCategory.isEmpty {
            filtered = filtered.filter { $0.category == selectedCategory }
        }
        
        return filtered
    }
    
    var activeSubscriptions: [Subscription] {
        var filtered = subscriptions.filter { !$0.isCancelled }
        
        // Apply category filter
        if !selectedCategory.isEmpty {
            filtered = filtered.filter { $0.category == selectedCategory }
        }
        
        // Apply sort
        switch sortOption {
        case .nextRenewal:
            filtered.sort { $0.nextRenewalDate < $1.nextRenewalDate }
        case .mostExpensive:
            filtered.sort { $0.monthlyPrice > $1.monthlyPrice }
        case .leastExpensive:
            filtered.sort { $0.monthlyPrice < $1.monthlyPrice }
        case .name:
            filtered.sort { $0.name < $1.name }
        }
        
        return filtered
    }
    
    var availableCategories: [String] {
        Categories.all
    }
    
    func setSortOption(_ option: SortOption) {
        sortOption = option
        UserDefaults.standard.set(option.rawValue, forKey: sortOptionKey)
    }
    
    func setSelectedCategory(_ category: String) {
        selectedCategory = category
    }
    
    var currencySymbol: String {
        switch selectedCurrency {
        case "USD": return "$"
        case "EUR": return "€"
        case "GBP": return "£"
        case "JPY": return "¥"
        default: return "$"
        }
    }
    
    func formatPrice(_ price: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = selectedCurrency
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter.string(from: NSNumber(value: price)) ?? "$\(String(format: "%.2f", price))"
    }
    
    func setCurrency(_ currency: String) {
        selectedCurrency = currency
        UserDefaults.standard.set(currency, forKey: currencyKey)
    }
    
    private func saveSubscriptions() {
        if let encoded = try? JSONEncoder().encode(subscriptions) {
            UserDefaults.standard.set(encoded, forKey: subscriptionsKey)
        }
    }
    
    private func loadSubscriptions() {
        if let data = UserDefaults.standard.data(forKey: subscriptionsKey),
           let decoded = try? JSONDecoder().decode([Subscription].self, from: data) {
            subscriptions = decoded
        }
    }
    
    private func loadCurrency() {
        if let currency = UserDefaults.standard.string(forKey: currencyKey) {
            selectedCurrency = currency
        }
    }
    
    private func loadSortOption() {
        if let optionString = UserDefaults.standard.string(forKey: sortOptionKey),
           let option = SortOption(rawValue: optionString) {
            sortOption = option
        }
    }
}

