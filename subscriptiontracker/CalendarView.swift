//
//  CalendarView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct CalendarView: View {
    @ObservedObject var store: SubscriptionStore
    @State private var currentDate = Date()
    
    private var calendar: Calendar {
        Calendar.current
    }
    
    private var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM"
        return formatter.string(from: currentDate)
    }
    
    private var spentThisMonth: Double {
        let calendar = Calendar.current
        let today = Date()
        let todayDay = calendar.component(.day, from: today)
        let startOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate))!
        let endOfMonth = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startOfMonth)!
        
        // Only calculate for current month
        guard calendar.isDate(currentDate, equalTo: today, toGranularity: .month) else {
            return 0
        }
        
        return store.activeSubscriptions
            .filter { subscription in
                // Subscription must have started by the end of this month
                guard subscription.startDate <= endOfMonth else { return false }
                
                // Get the renewal day (day of month when subscription renews)
                let renewalDay = calendar.component(.day, from: subscription.startDate)
                
                // Handle edge case: if renewal day doesn't exist in current month, use last day
                let maxDay = calendar.range(of: .day, in: .month, for: currentDate)?.count ?? 31
                let actualRenewalDay = min(renewalDay, maxDay)
                
                // Count as spent if renewal day is on or before today
                return actualRenewalDay <= todayDay
            }
            .reduce(0) { $0 + $1.monthlyPrice }
    }
    
    private var upcomingTotal: Double {
        let calendar = Calendar.current
        let today = Date()
        let todayDay = calendar.component(.day, from: today)
        let startOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate))!
        let endOfMonth = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startOfMonth)!
        
        // Only calculate for current month
        guard calendar.isDate(currentDate, equalTo: today, toGranularity: .month) else {
            return 0
        }
        
        return store.activeSubscriptions
            .filter { subscription in
                // Subscription must have started by the end of this month
                guard subscription.startDate <= endOfMonth else { return false }
                
                // Get the renewal day (day of month when subscription renews)
                let renewalDay = calendar.component(.day, from: subscription.startDate)
                
                // Handle edge case: if renewal day doesn't exist in current month, use last day
                let maxDay = calendar.range(of: .day, in: .month, for: currentDate)?.count ?? 31
                let actualRenewalDay = min(renewalDay, maxDay)
                
                // Count as upcoming if renewal day is after today
                return actualRenewalDay > todayDay
            }
            .reduce(0) { $0 + $1.monthlyPrice }
    }
    
    private var subscriptionsByDate: [Int: [Subscription]] {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: currentDate)
        guard let monthStart = calendar.date(from: components),
              let monthEnd = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: monthStart) else {
            return [:]
        }
        
        var dict: [Int: [Subscription]] = [:]
        
        for subscription in store.activeSubscriptions {
            // Get the day of month from the start date (this is the renewal day)
            let renewalDay = calendar.component(.day, from: subscription.startDate)
            
            // Check if subscription is active during this month
            // A subscription is active if:
            // 1. It has started (startDate <= monthEnd)
            // 2. It hasn't been cancelled OR cancellation date is after monthEnd
            let isStarted = subscription.startDate <= monthEnd
            let isActive = !subscription.isCancelled || 
                          (subscription.isCancelled && subscription.cancellationDate != nil && subscription.cancellationDate! > monthEnd)
            
            if isStarted && isActive {
                // Handle edge case: if renewal day doesn't exist in current month (e.g., Jan 31 -> Feb 28/29)
                // Use the last day of the month in that case
                let dayToShow = min(renewalDay, daysInMonth)
                
                if dict[dayToShow] == nil {
                    dict[dayToShow] = []
                }
                dict[dayToShow]?.append(subscription)
            }
        }
        
        return dict
    }
    
    private var firstWeekdayOfMonth: Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: currentDate)
        guard let firstDay = calendar.date(from: components) else { return 0 }
        let weekday = calendar.component(.weekday, from: firstDay)
        // Convert from Sunday = 1 to Monday = 0
        return (weekday + 5) % 7
    }
    
    private var daysInMonth: Int {
        let calendar = Calendar.current
        let range = calendar.range(of: .day, in: .month, for: currentDate)
        return range?.count ?? 0
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Totals section
                        HStack(spacing: 12) {
                            // Spent This Month card
                            VStack(alignment: .leading, spacing: 8) {
                                Text(store.formatPrice(spentThisMonth))
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                Text("Spent This Month")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(red: 0.1, green: 0.1, blue: 0.1))
                            )
                            
                            // Upcoming card
                            VStack(alignment: .leading, spacing: 8) {
                                Text(store.formatPrice(upcomingTotal))
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                Text("Upcoming")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(red: 0.1, green: 0.1, blue: 0.1))
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                        
                        // Days of week header
                        HStack(spacing: 0) {
                            ForEach(["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"], id: \.self) { day in
                                Text(day)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                    .frame(maxWidth: .infinity)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 8)
                        
                        // Calendar grid - larger cells
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
                            // Empty cells for days before month starts
                            ForEach(Array(0..<firstWeekdayOfMonth).map { -$0 - 1 }, id: \.self) { _ in
                                Color.clear
                                    .aspectRatio(1, contentMode: .fit)
                            }
                            
                            // Days of the month
                            ForEach(1...daysInMonth, id: \.self) { day in
                                CalendarDayCell(
                                    day: day,
                                    subscriptions: subscriptionsByDate[day] ?? [],
                                    store: store,
                                    isToday: isToday(day: day)
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
            .preferredColorScheme(.dark)
            .navigationTitle(monthYearString)
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    // Month navigation
                    HStack(spacing: 16) {
                        Button(action: {
                            withAnimation {
                                currentDate = calendar.date(byAdding: .month, value: -1, to: currentDate) ?? currentDate
                            }
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white)
                        }
                        
                        Button(action: {
                            withAnimation {
                                currentDate = calendar.date(byAdding: .month, value: 1, to: currentDate) ?? currentDate
                            }
                        }) {
                            Image(systemName: "chevron.right")
                                .foregroundColor(.white)
                        }
                    }
                }
            }
        }
    }
    
    private func isToday(day: Int) -> Bool {
        let calendar = Calendar.current
        let today = Date()
        let todayComponents = calendar.dateComponents([.year, .month, .day], from: today)
        let currentComponents = calendar.dateComponents([.year, .month], from: currentDate)
        
        return todayComponents.year == currentComponents.year &&
               todayComponents.month == currentComponents.month &&
               todayComponents.day == day
    }
}

struct CalendarDayCell: View {
    let day: Int
    let subscriptions: [Subscription]
    @ObservedObject var store: SubscriptionStore
    let isToday: Bool
    
    var body: some View {
        VStack(spacing: 6) {
            Text("\(day)")
                .font(.system(size: 16, weight: isToday ? .bold : .regular))
                .foregroundColor(isToday ? Color.purple : .white)
                .padding(.top, 8)
            
            // Subscription icons - show more icons with better layout
            if !subscriptions.isEmpty {
                VStack(spacing: 4) {
                    if subscriptions.count <= 3 {
                        // Show all icons in a row if 3 or fewer
                        HStack(spacing: 4) {
                            ForEach(subscriptions) { subscription in
                                SubscriptionIcon(subscription: subscription, store: store)
                            }
                        }
                    } else {
                        // Show first 4 icons in a 2x2 grid
                        VStack(spacing: 4) {
                            HStack(spacing: 4) {
                                ForEach(subscriptions.prefix(2)) { subscription in
                                    SubscriptionIcon(subscription: subscription, store: store)
                                }
                            }
                            HStack(spacing: 4) {
                                ForEach(Array(subscriptions.dropFirst(2).prefix(2))) { subscription in
                                    SubscriptionIcon(subscription: subscription, store: store)
                                }
                                if subscriptions.count > 4 {
                                    Text("+\(subscriptions.count - 4)")
                                        .font(.system(size: 8, weight: .bold))
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                    }
                }
                .padding(.bottom, 4)
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(1, contentMode: .fit)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(isToday ? Color.purple.opacity(0.3) : Color(red: 0.1, green: 0.1, blue: 0.1))
        )
    }
}

struct SubscriptionIcon: View {
    let subscription: Subscription
    @ObservedObject var store: SubscriptionStore
    
    private var iconColor: Color {
        // Different colors based on subscription name for visual distinction
        let name = subscription.name.lowercased()
        if name.contains("youtube") {
            return .red
        } else if name.contains("icloud") || name.contains("cloud") {
            return .blue
        } else if name.contains("voxi") || name.contains("v") {
            return .white
        } else if name.contains("claude") {
            return .orange
        } else if name.contains("cursor") {
            return .purple
        } else {
            return .purple
        }
    }
    
    private var iconSymbol: String? {
        // Return SF Symbol if available, otherwise nil
        let name = subscription.name.lowercased()
        if name.contains("youtube") {
            return "play.rectangle.fill"
        } else if name.contains("icloud") || name.contains("cloud") {
            return "cloud.fill"
        } else {
            return nil
        }
    }
    
    var body: some View {
        Group {
            if let symbol = iconSymbol {
                // Use SF Symbol for known services
                Image(systemName: symbol)
                    .font(.system(size: 14))
                    .foregroundColor(iconColor)
                    .frame(width: 20, height: 20)
            } else {
                // Use initial letter in a circle
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.purple.opacity(0.7),
                                Color.pink.opacity(0.7)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 20, height: 20)
                    .overlay {
                        Text(String(subscription.name.prefix(1).uppercased()))
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white)
                    }
            }
        }
    }
}

