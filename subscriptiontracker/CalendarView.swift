//
//  CalendarView.swift
//  subscriptiontracker
//
//  Created by Hasan on 03/01/2026.
//

import SwiftUI

struct CalendarView: View {
    @ObservedObject var store: SubscriptionStore
    @State private var selectedMonth = Date()

    private var monthName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: selectedMonth)
    }

    private var totalSpentThisMonth: Double {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: selectedMonth)
        guard let monthStart = calendar.date(from: components),
              let monthEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: monthStart) else {
            return 0
        }

        return store.subscriptions
            .filter { !$0.isCancelled }
            .filter { subscription in
                let renewalDay = calendar.component(.day, from: subscription.startDate)
                if let renewalDate = getNextRenewalInMonth(for: subscription, in: selectedMonth) {
                    return renewalDate <= monthEnd
                }
                return false
            }
            .reduce(0) { $0 + $1.monthlyPrice }
    }

    private var upcomingSpendThisMonth: Double {
        let calendar = Calendar.current
        let today = Date()
        let components = calendar.dateComponents([.year, .month], from: selectedMonth)
        guard let monthStart = calendar.date(from: components),
              let monthEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: monthStart) else {
            return 0
        }

        // Only count renewals that haven't happened yet this month
        return store.subscriptions
            .filter { !$0.isCancelled }
            .filter { subscription in
                if let renewalDate = getNextRenewalInMonth(for: subscription, in: selectedMonth) {
                    return renewalDate > today && renewalDate <= monthEnd
                }
                return false
            }
            .reduce(0) { $0 + $1.monthlyPrice }
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        // Month Name
                        Text(monthName)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.top, 20)

                        // Spending Summary
                        HStack(spacing: 16) {
                            VStack(spacing: 8) {
                                Text("Total Spent")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text(store.formatPrice(totalSpentThisMonth))
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.blue)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                            .cornerRadius(12)

                            VStack(spacing: 8) {
                                Text("Upcoming")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text(store.formatPrice(upcomingSpendThisMonth))
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.purple)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                            .cornerRadius(12)
                        }
                        .padding(.horizontal, 20)

                        // Calendar Grid
                        VStack(spacing: 0) {
                            // Weekday headers
                            HStack(spacing: 0) {
                                ForEach(["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"], id: \.self) { day in
                                    Text(day)
                                        .font(.caption)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.gray)
                                        .frame(maxWidth: .infinity)
                                }
                            }
                            .padding(.bottom, 12)

                            // Days grid
                            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
                                ForEach(daysInMonth(), id: \.self) { date in
                                    if let date = date {
                                        DayCell(date: date, subscriptions: subscriptionsOnDate(date), isToday: isToday(date), store: store)
                                    } else {
                                        Color.clear
                                            .aspectRatio(1, contentMode: .fit)
                                    }
                                }
                            }
                        }
                        .padding(20)
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)

                        Spacer(minLength: 40)
                    }
                }
            }
            .preferredColorScheme(.dark)
            .navigationTitle("Calendar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    private func daysInMonth() -> [Date?] {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: selectedMonth)
        guard let monthStart = calendar.date(from: components),
              let range = calendar.range(of: .day, in: .month, for: monthStart) else {
            return []
        }

        let firstWeekday = calendar.component(.weekday, from: monthStart)
        var days: [Date?] = Array(repeating: nil, count: firstWeekday - 1)

        for day in range {
            if let date = calendar.date(byAdding: .day, value: day - 1, to: monthStart) {
                days.append(date)
            }
        }

        return days
    }

    private func isToday(_ date: Date) -> Bool {
        Calendar.current.isDateInToday(date)
    }

    private func subscriptionsOnDate(_ date: Date) -> [Subscription] {
        let calendar = Calendar.current
        let day = calendar.component(.day, from: date)

        return store.subscriptions
            .filter { !$0.isCancelled }
            .filter { subscription in
                let startDay = calendar.component(.day, from: subscription.startDate)
                return startDay == day
            }
    }

    private func getNextRenewalInMonth(for subscription: Subscription, in month: Date) -> Date? {
        let calendar = Calendar.current
        let renewalDay = calendar.component(.day, from: subscription.startDate)

        var components = calendar.dateComponents([.year, .month], from: month)
        components.day = min(renewalDay, daysInSpecificMonth(month))

        return calendar.date(from: components)
    }

    private func daysInSpecificMonth(_ date: Date) -> Int {
        let calendar = Calendar.current
        let range = calendar.range(of: .day, in: .month, for: date)
        return range?.count ?? 30
    }
}

struct DayCell: View {
    let date: Date
    let subscriptions: [Subscription]
    let isToday: Bool
    @ObservedObject var store: SubscriptionStore

    private var dayNumber: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        return formatter.string(from: date)
    }

    var body: some View {
        VStack(spacing: 4) {
            Text(dayNumber)
                .font(.system(size: 14, weight: isToday ? .bold : .regular))
                .foregroundColor(isToday ? .black : .white)
                .frame(width: 28, height: 28)
                .background(isToday ? Color.blue : Color.clear)
                .clipShape(Circle())

            // Subscription indicators
            if !subscriptions.isEmpty {
                HStack(spacing: 2) {
                    ForEach(subscriptions.prefix(3), id: \.id) { subscription in
                        Circle()
                            .fill(colorForCategory(subscription.category))
                            .frame(width: 4, height: 4)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(1, contentMode: .fit)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(isToday ? Color.blue.opacity(0.1) : Color.clear)
        )
    }

    private func colorForCategory(_ category: String) -> Color {
        switch category {
        case "Streaming": return .purple
        case "Music": return .pink
        case "Fitness": return .green
        case "Food": return .orange
        case "Software": return .blue
        case "Gaming": return .red
        case "Cloud Storage": return .cyan
        case "Productivity": return .yellow
        case "News": return .indigo
        case "Entertainment": return .mint
        case "Phone Bills": return .teal
        case "Car": return .brown
        case "Travel": return .indigo
        default: return .gray
        }
    }
}
