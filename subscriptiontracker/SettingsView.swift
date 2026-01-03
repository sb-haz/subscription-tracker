//
//  SettingsView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI
import StoreKit
import UserNotifications

struct SettingsView: View {
    @ObservedObject var store: SubscriptionStore
    @State private var showingNotifications = false
    @State private var showingPaymentMethods = false
    @State private var showingDataOptions = false
    @State private var showingExportAlert = false
    @State private var showingDeleteAlert = false

    let currencies = [
        ("USD", "$ - US Dollar"),
        ("EUR", "€ - Euro"),
        ("GBP", "£ - British Pound"),
        ("JPY", "¥ - Japanese Yen"),
        ("CAD", "$ - Canadian Dollar"),
        ("AUD", "$ - Australian Dollar")
    ]

    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        // Currency Section
                        VStack(spacing: 0) {
                            SettingsRow(icon: "dollarsign.circle.fill", title: "Preferred currency", subtitle: currencyName) {}
                                .overlay(
                                    Picker("", selection: $store.selectedCurrency) {
                                        ForEach(currencies, id: \.0) { code, name in
                                            Text(name).tag(code)
                                        }
                                    }
                                    .pickerStyle(.menu)
                                    .labelsHidden()
                                    .opacity(0.01)
                                )
                        }
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)
                        .onChange(of: store.selectedCurrency) { oldValue, newValue in
                            store.setCurrency(newValue)
                        }

                        // Payment & Notifications Section
                        VStack(spacing: 0) {
                            NavigationLink(destination: PaymentMethodsView()) {
                                SettingsRow(icon: "creditcard.fill", title: "Payment methods", subtitle: nil) {}
                            }

                            Divider()
                                .background(Color.gray.opacity(0.3))
                                .padding(.leading, 60)

                            NavigationLink(destination: NotificationSettingsView(store: store)) {
                                SettingsRow(icon: "bell.fill", title: "Notifications", subtitle: "On") {}
                            }
                        }
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)

                        // Social Section
                        VStack(spacing: 0) {
                            Button {
                                requestReview()
                            } label: {
                                SettingsRow(icon: "star.fill", title: "Leave a review", subtitle: nil) {}
                            }

                            Divider()
                                .background(Color.gray.opacity(0.3))
                                .padding(.leading, 60)

                            Button {
                                shareApp()
                            } label: {
                                SettingsRow(icon: "square.and.arrow.up.fill", title: "Share with a friend", subtitle: nil) {}
                            }
                        }
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)

                        // Data Section
                        VStack(spacing: 0) {
                            NavigationLink(destination: DataManagementView(store: store)) {
                                SettingsRow(icon: "externaldrive.fill", title: "Data", subtitle: nil) {}
                            }

                            Divider()
                                .background(Color.gray.opacity(0.3))
                                .padding(.leading, 60)

                            NavigationLink(destination: FeedbackView()) {
                                SettingsRow(icon: "envelope.fill", title: "Feedback & Support", subtitle: nil) {}
                            }
                        }
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)

                        Spacer(minLength: 40)
                    }
                    .padding(.top, 20)
                }
            }
            .preferredColorScheme(.dark)
            .navigationTitle("Settings")
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    private var currencyName: String {
        currencies.first(where: { $0.0 == store.selectedCurrency })?.1 ?? store.selectedCurrency
    }

    private func requestReview() {
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: scene)
        }
    }

    private func shareApp() {
        let text = "Check out this subscription tracker app!"
        let url = URL(string: "https://apps.apple.com")! // Replace with actual app URL
        let activityVC = UIActivityViewController(activityItems: [text, url], applicationActivities: nil)

        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = scene.windows.first,
           let rootVC = window.rootViewController {
            rootVC.present(activityVC, animated: true)
        }
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let subtitle: String?
    let action: () -> Void

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(.white)
                .frame(width: 28, height: 28)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                    .foregroundColor(.white)
            }

            Spacer()

            if let subtitle = subtitle {
                Text(subtitle)
                    .font(.body)
                    .foregroundColor(.gray)
            }

            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.gray)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .contentShape(Rectangle())
    }
}

// MARK: - Payment Methods View
struct PaymentMethodsView: View {
    @State private var paymentMethods: [String] = []

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 16) {
                    if paymentMethods.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "creditcard")
                                .font(.system(size: 50))
                                .foregroundColor(.gray)
                                .padding(.top, 60)

                            Text("No payment methods")
                                .font(.headline)
                                .foregroundColor(.white)

                            Text("Add your payment methods to track which cards are used for subscriptions")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                        }
                    }

                    Spacer()
                }
                .padding(.top, 20)
            }
        }
        .preferredColorScheme(.dark)
        .navigationTitle("Payment methods")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.black, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

// MARK: - Notification Settings View
struct NotificationSettingsView: View {
    @ObservedObject var store: SubscriptionStore
    @State private var notificationsEnabled = true
    @State private var daysBeforeRenewal = 3
    @State private var notificationTime: Date = {
        var components = Calendar.current.dateComponents([.year, .month, .day], from: Date())
        components.hour = 9
        components.minute = 0
        return Calendar.current.date(from: components) ?? Date()
    }()
    @State private var notifyOnRenewalDay = true
    @State private var notifyBeforeRenewal = true

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    // Enable Notifications
                    VStack(spacing: 0) {
                        HStack {
                            Image(systemName: "bell.fill")
                                .foregroundColor(.white)
                            Text("Enable Notifications")
                                .foregroundColor(.white)
                            Spacer()
                            Toggle("", isOn: $notificationsEnabled)
                                .labelsHidden()
                        }
                        .padding(20)
                    }
                    .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                    .cornerRadius(12)
                    .padding(.horizontal, 20)

                    if notificationsEnabled {
                        // Notification Time
                        VStack(spacing: 0) {
                            HStack {
                                Image(systemName: "clock.fill")
                                    .foregroundColor(.white)
                                Text("Notification Time")
                                    .foregroundColor(.white)
                                Spacer()
                                DatePicker("", selection: $notificationTime, displayedComponents: .hourAndMinute)
                                    .labelsHidden()
                            }
                            .padding(20)
                        }
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)

                        // Notification Settings
                        VStack(spacing: 0) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("On Renewal Day")
                                        .foregroundColor(.white)
                                    Text("Get notified on the day of renewal")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                Toggle("", isOn: $notifyOnRenewalDay)
                                    .labelsHidden()
                            }
                            .padding(20)

                            Divider()
                                .background(Color.gray.opacity(0.3))
                                .padding(.leading, 20)

                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Before Renewal")
                                        .foregroundColor(.white)
                                    Text("Get notified \(daysBeforeRenewal) days before renewal")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                Toggle("", isOn: $notifyBeforeRenewal)
                                    .labelsHidden()
                            }
                            .padding(20)

                            if notifyBeforeRenewal {
                                Divider()
                                    .background(Color.gray.opacity(0.3))
                                    .padding(.leading, 20)

                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Days Before")
                                        .foregroundColor(.white)
                                    Picker("Days", selection: $daysBeforeRenewal) {
                                        Text("1 day").tag(1)
                                        Text("2 days").tag(2)
                                        Text("3 days").tag(3)
                                        Text("5 days").tag(5)
                                        Text("7 days").tag(7)
                                    }
                                    .pickerStyle(.segmented)
                                }
                                .padding(20)
                            }
                        }
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)

                        // Test Notification Button
                        Button {
                            sendTestNotification()
                        } label: {
                            HStack {
                                Image(systemName: "paperplane.fill")
                                    .foregroundColor(.white)
                                Text("Send Test Notification")
                                    .foregroundColor(.white)
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(16)
                            .background(Color.blue)
                            .cornerRadius(12)
                        }
                        .padding(.horizontal, 20)
                    }

                    Spacer(minLength: 40)
                }
                .padding(.top, 20)
            }
        }
        .preferredColorScheme(.dark)
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.black, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    private func sendTestNotification() {
        // Request notification permission and send test
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                let content = UNMutableNotificationContent()
                content.title = "Subscription Reminder"
                content.body = "Your Netflix subscription renews in 3 days for $15.99"
                content.sound = .default

                let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
                let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)

                UNUserNotificationCenter.current().add(request)
            }
        }
    }
}

// MARK: - Data Management View
struct DataManagementView: View {
    @ObservedObject var store: SubscriptionStore
    @State private var showingExportAlert = false
    @State private var showingDeleteAlert = false
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    // Export Subscriptions
                    Button {
                        exportSubscriptions()
                    } label: {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                                .frame(width: 28, height: 28)

                            Text("Export Subscriptions")
                                .font(.body)
                                .foregroundColor(.white)

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        .padding(20)
                    }
                    .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                    .cornerRadius(12)
                    .padding(.horizontal, 20)

                    // Delete All Subscriptions
                    Button {
                        showingDeleteAlert = true
                    } label: {
                        HStack {
                            Image(systemName: "trash")
                                .font(.system(size: 20))
                                .foregroundColor(.red)
                                .frame(width: 28, height: 28)

                            Text("Delete All Subscriptions")
                                .font(.body)
                                .foregroundColor(.red)

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        .padding(20)
                    }
                    .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                    .cornerRadius(12)
                    .padding(.horizontal, 20)

                    Spacer(minLength: 40)
                }
                .padding(.top, 20)
            }
        }
        .preferredColorScheme(.dark)
        .navigationTitle("Data")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.black, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .alert("Delete All Subscriptions", isPresented: $showingDeleteAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                deleteAllSubscriptions()
            }
        } message: {
            Text("Are you sure you want to delete all subscriptions? This action cannot be undone.")
        }
    }

    private func exportSubscriptions() {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted

        if let data = try? encoder.encode(store.subscriptions),
           let jsonString = String(data: data, encoding: .utf8) {
            let activityVC = UIActivityViewController(
                activityItems: [jsonString],
                applicationActivities: nil
            )

            if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = scene.windows.first,
               let rootVC = window.rootViewController {
                rootVC.present(activityVC, animated: true)
            }
        }
    }

    private func deleteAllSubscriptions() {
        store.subscriptions.removeAll()
        UserDefaults.standard.removeObject(forKey: "saved_subscriptions")
        dismiss()
    }
}

// MARK: - Feedback View
struct FeedbackView: View {
    @State private var feedbackItems: [(String, String, String)] = [
        ("Feature Request", "Add budgets", "2 days ago"),
        ("Bug Report", "App crashes on iPad", "1 week ago")
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 16) {
                    // Feedback List
                    ForEach(feedbackItems, id: \.1) { type, title, time in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(type)
                                    .font(.caption)
                                    .foregroundColor(.blue)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.blue.opacity(0.2))
                                    .cornerRadius(4)

                                Spacer()

                                Text(time)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }

                            Text(title)
                                .font(.body)
                                .foregroundColor(.white)
                        }
                        .padding(16)
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                    }
                    .padding(.horizontal, 20)

                    // Contact Email
                    VStack(spacing: 8) {
                        Text("Have feedback or found a bug?")
                            .font(.subheadline)
                            .foregroundColor(.gray)

                        Button {
                            if let url = URL(string: "mailto:support@subscriptiontracker.app") {
                                UIApplication.shared.open(url)
                            }
                        } label: {
                            Text("support@subscriptiontracker.app")
                                .font(.body)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                }
                .padding(.top, 20)
            }
        }
        .preferredColorScheme(.dark)
        .navigationTitle("Feedback & Support")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.black, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    // Add new feedback
                } label: {
                    Image(systemName: "plus")
                        .foregroundColor(.white)
                }
            }
        }
    }
}

