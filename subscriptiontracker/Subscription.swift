//
//  Subscription.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import Foundation

struct Subscription: Identifiable, Codable {
    let id: UUID
    var name: String
    var startDate: Date
    var monthlyPrice: Double
    var category: String
    var isCancelled: Bool
    var cancellationDate: Date?

    init(id: UUID = UUID(), name: String, startDate: Date, monthlyPrice: Double, category: String, isCancelled: Bool = false, cancellationDate: Date? = nil) {
        self.id = id
        self.name = name
        self.startDate = startDate
        self.monthlyPrice = monthlyPrice
        self.category = category
        self.isCancelled = isCancelled
        self.cancellationDate = cancellationDate
    }
    
    var yearlyPrice: Double {
        monthlyPrice * 12
    }
    
    var nextRenewalDate: Date {
        let calendar = Calendar.current
        let today = Date()
        
        // Get the day component from the start date
        let startDay = calendar.component(.day, from: startDate)
        
        // Start with this month
        var components = calendar.dateComponents([.year, .month], from: today)
        components.day = startDay
        
        // Try to create a date this month
        var nextRenewal = calendar.date(from: components)
        
        // If the date doesn't exist this month (e.g., Feb 31) or has passed, move to next month
        if nextRenewal == nil || nextRenewal! <= today {
            components.month = (components.month ?? 0) + 1
            if components.month ?? 0 > 12 {
                components.month = 1
                components.year = (components.year ?? 0) + 1
            }
            nextRenewal = calendar.date(from: components)
            
            // Handle edge case where day doesn't exist in next month (e.g., Jan 31 -> Feb 28/29)
            while nextRenewal == nil {
                components.day = (components.day ?? 0) - 1
                nextRenewal = calendar.date(from: components)
            }
        }
        
        return nextRenewal ?? startDate
    }
    
    var daysUntilRenewal: Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: Date(), to: nextRenewalDate)
        return max(0, components.day ?? 0)
    }
    
    var renewalText: String {
        let days = daysUntilRenewal
        if days == 0 {
            return "Renews today"
        } else if days == 1 {
            return "Renews in 1 day"
        } else {
            return "Renews in \(days) days"
        }
    }
    
    var totalSpent: Double {
        let calendar = Calendar.current
        let monthsSinceStart = calendar.dateComponents([.month], from: startDate, to: Date()).month ?? 0
        return monthlyPrice * Double(max(0, monthsSinceStart))
    }
    
    var subscribedDuration: String {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.month, .day], from: startDate, to: Date())
        let months = components.month ?? 0
        let days = components.day ?? 0
        
        if months > 0 {
            return "\(months) month\(months > 1 ? "s" : ""), \(days) day\(days != 1 ? "s" : "")"
        } else {
            return "\(days) day\(days != 1 ? "s" : "")"
        }
    }
}

