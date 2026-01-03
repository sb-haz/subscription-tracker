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

enum AnalyticsDisplayMode: String, CaseIterable {
    case monthly = "Monthly"
    case yearly = "Yearly"
}

enum PlanetTheme: String, CaseIterable {
    case sun = "Sun"
    case heart = "Heart"
    case moon = "Moon"
}

struct MonthlySpendingData: Identifiable {
    let id = UUID()
    let month: Date
    let amount: Double
}

class SubscriptionStore: ObservableObject {
    @Published var subscriptions: [Subscription] = []
    @Published var selectedCurrency: String = "USD"
    @Published var selectedCategory: String = ""
    @Published var sortOption: SortOption = .nextRenewal
    @Published var analyticsDisplayMode: AnalyticsDisplayMode = .monthly
    @Published var planetTheme: PlanetTheme = .sun

    private let subscriptionsKey = "saved_subscriptions"
    private let currencyKey = "selected_currency"
    private let sortOptionKey = "sort_option"
    private let analyticsDisplayModeKey = "analytics_display_mode"
    private let planetThemeKey = "planet_theme"
    
    init() {
        loadSubscriptions()
        loadCurrency()
        loadSortOption()
        loadAnalyticsDisplayMode()
        loadPlanetTheme()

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
    
    func toggleCancelled(for subscription: Subscription, cancellationDate: Date?) {
        if let index = subscriptions.firstIndex(where: { $0.id == subscription.id }) {
            subscriptions[index].isCancelled.toggle()
            subscriptions[index].cancellationDate = subscriptions[index].isCancelled ? cancellationDate : nil
            saveSubscriptions()
        }
    }
    
    var totalYearlyCost: Double {
        filteredActiveSubscriptions.reduce(0) { $0 + $1.yearlyPrice }
    }

    var totalMonthlyCost: Double {
        filteredActiveSubscriptions.reduce(0) { $0 + $1.monthlyPrice }
    }

    func getMonthlySpendingHistory(months: Int = 12) -> [MonthlySpendingData] {
        let calendar = Calendar.current
        let today = Date()
        var data: [MonthlySpendingData] = []

        // Go back 'months' number of months
        for monthOffset in (0..<months).reversed() {
            guard let monthDate = calendar.date(byAdding: .month, value: -monthOffset, to: today),
                  let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: monthDate)),
                  let monthEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: monthStart) else {
                continue
            }

            // Calculate total for subscriptions that were active during this month
            // A subscription is active in a month if it started on or before the end of that month
            let monthTotal = subscriptions
                .filter { !$0.isCancelled }
                .filter { $0.startDate <= monthEnd }
                .reduce(0.0) { $0 + $1.monthlyPrice }

            data.append(MonthlySpendingData(month: monthStart, amount: monthTotal))
        }

        return data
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
        // Format manually to avoid currency code prefix (e.g., "US$")
        let formattedNumber: String
        if selectedCurrency == "JPY" {
            formattedNumber = String(format: "%.0f", price)
        } else {
            formattedNumber = String(format: "%.2f", price)
        }
        return "\(currencySymbol)\(formattedNumber)"
    }
    
    func setCurrency(_ currency: String) {
        selectedCurrency = currency
        UserDefaults.standard.set(currency, forKey: currencyKey)
    }

    func setAnalyticsDisplayMode(_ mode: AnalyticsDisplayMode) {
        analyticsDisplayMode = mode
        UserDefaults.standard.set(mode.rawValue, forKey: analyticsDisplayModeKey)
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

    private func loadAnalyticsDisplayMode() {
        if let modeString = UserDefaults.standard.string(forKey: analyticsDisplayModeKey),
           let mode = AnalyticsDisplayMode(rawValue: modeString) {
            analyticsDisplayMode = mode
        }
    }
    
    func setPlanetTheme(_ theme: PlanetTheme) {
        planetTheme = theme
        UserDefaults.standard.set(theme.rawValue, forKey: planetThemeKey)
    }
    
    private func loadPlanetTheme() {
        if let themeString = UserDefaults.standard.string(forKey: planetThemeKey),
           let theme = PlanetTheme(rawValue: themeString) {
            planetTheme = theme
        }
    }
}

