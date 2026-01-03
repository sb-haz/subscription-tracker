//
//  ContentView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI
import UIKit

struct ContentView: View {
    @StateObject private var store = SubscriptionStore()
    
    var body: some View {
        TabView {
            SubscriptionListView(store: store)
                .tabItem {
                    Label("Subscriptions", systemImage: "list.bullet")
                }
            
            AnalyticsView(store: store)
                .tabItem {
                    Label("Analytics", systemImage: "chart.bar")
                }

            CalendarView(store: store)
                .tabItem {
                    Label("Calendar", systemImage: "calendar")
                }

            SettingsView(store: store)
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            // Configure tab bar appearance for dark theme
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = .black
            appearance.shadowColor = .clear
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}

#Preview {
    ContentView()
}
