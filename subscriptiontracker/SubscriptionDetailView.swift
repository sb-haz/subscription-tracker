//
//  SubscriptionDetailView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct SubscriptionDetailView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var store: SubscriptionStore
    let subscriptionId: UUID
    @State private var showingEditView = false
    @State private var showingDeleteAlert = false
    @State private var showingCancellationDatePicker = false
    @State private var cancellationDate = Date()
    
    private var subscription: Subscription? {
        store.subscriptions.first { $0.id == subscriptionId }
    }
    
    init(store: SubscriptionStore, subscription: Subscription) {
        self.store = store
        self.subscriptionId = subscription.id
    }
    
    var body: some View {
        Group {
            if let subscription = subscription {
                ZStack {
                    // Dark purple gradient background
                    LinearGradient(
                        colors: [
                            Color(red: 0.2, green: 0.1, blue: 0.3),
                            Color(red: 0.15, green: 0.05, blue: 0.25)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .ignoresSafeArea()
                    
                    ScrollView {
                        VStack(alignment: .leading, spacing: 24) {
                            // Subscription header
                            HStack(spacing: 16) {
                                // Icon/Logo circle
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.red.opacity(0.8), Color.red.opacity(0.6)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 60, height: 60)
                                    .overlay {
                                        if ServiceIcons.hasIcon(for: subscription.name) {
                                            Image(systemName: ServiceIcons.icon(for: subscription.name))
                                                .font(.system(size: 28))
                                                .foregroundColor(.white)
                                        } else {
                                            Text(String(subscription.name.prefix(1).uppercased()))
                                                .font(.title)
                                                .fontWeight(.bold)
                                                .foregroundColor(.white)
                                        }
                                    }
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(subscription.name)
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                    
                                    Text(store.formatPrice(subscription.monthlyPrice))
                                        .font(.title3)
                                        .foregroundColor(.white)
                                }
                                
                                Spacer()
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 20)
                            
                            // Subscription details card
                            VStack(alignment: .leading, spacing: 16) {
                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Billing")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                        Text("Monthly")
                                            .font(.body)
                                            .foregroundColor(.white)
                                    }
                                    
                                    Spacer()
                                    
                                    VStack(alignment: .trailing, spacing: 2) {
                                        Text("Next payment")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                        Text(formatDate(subscription.nextRenewalDate))
                                            .font(.body)
                                            .foregroundColor(.white)
                                    }
                                }
                                
                                Divider()
                                    .background(Color.gray.opacity(0.3))
                                
                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Total spent")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                        Text(store.formatPrice(subscription.totalSpent))
                                            .font(.body)
                                            .foregroundColor(.white)
                                    }
                                    
                                    Spacer()
                                    
                                    VStack(alignment: .trailing, spacing: 2) {
                                        Text("Subscribed")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                        Text(subscription.subscribedDuration)
                                            .font(.body)
                                            .foregroundColor(.white)
                                    }
                                }
                                
                                Divider()
                                    .background(Color.gray.opacity(0.3))
                                
                                HStack {
                                    Text("Category")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    Spacer()
                                    Text(subscription.category)
                                        .font(.body)
                                        .foregroundColor(.white)
                                }
                            }
                            .padding(20)
                            .background(Color(red: 0.25, green: 0.15, blue: 0.35))
                            .cornerRadius(16)
                            .padding(.horizontal, 20)
                            
                            // Billing history card
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text("Billing History")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                    Spacer()
                                    Button(action: {}) {
                                        Image(systemName: "pencil")
                                            .font(.caption)
                                            .foregroundColor(.white)
                                            .padding(8)
                                            .background(Color.white.opacity(0.2))
                                            .clipShape(Circle())
                                    }
                                }
                                
                                HStack {
                                    Text(formatDate(subscription.startDate))
                                        .font(.body)
                                        .foregroundColor(.white)
                                    Spacer()
                                    Text("Subscribed")
                                        .font(.body)
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding(20)
                            .background(Color(red: 0.25, green: 0.15, blue: 0.35))
                            .cornerRadius(16)
                            .padding(.horizontal, 20)
                            
                            Spacer(minLength: 100)
                        }
                    }
                }
                .preferredColorScheme(.dark)
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color.clear, for: .navigationBar)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Edit") {
                            showingEditView = true
                        }
                        .foregroundColor(.white)
                    }
                }
                .sheet(isPresented: $showingEditView) {
                    if let sub = store.subscriptions.first(where: { $0.id == subscriptionId }) {
                        EditSubscriptionView(store: store, subscription: sub)
                    }
                }
                .overlay(alignment: .bottom) {
                    // Action buttons at bottom
                    VStack(spacing: 16) {
                        Button(action: {
                            if let sub = store.subscriptions.first(where: { $0.id == subscriptionId }) {
                                if sub.isCancelled {
                                    // Reactivate
                                    store.toggleCancelled(for: sub, cancellationDate: nil)
                                } else {
                                    // Show date picker for cancellation
                                    showingCancellationDatePicker = true
                                }
                            }
                        }) {
                            Text(subscription.isCancelled ? "Mark as Active" : "Mark as Cancelled")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: [Color.purple, Color.purple.opacity(0.8)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(12)
                        }
                        
                        Button(action: {
                            showingDeleteAlert = true
                        }) {
                            Text("Delete subscription")
                                .font(.body)
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(red: 0.2, green: 0.1, blue: 0.3).opacity(0),
                                Color(red: 0.2, green: 0.1, blue: 0.3)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .frame(height: 150)
                        .blur(radius: 10)
                    )
                }
                .alert("Delete Subscription", isPresented: $showingDeleteAlert) {
                    Button("Cancel", role: .cancel) {}
                    Button("Delete", role: .destructive) {
                        store.deleteSubscription(id: subscription.id)
                        dismiss()
                    }
                } message: {
                    Text("Are you sure you want to delete \(subscription.name)? This action cannot be undone.")
                }
                .sheet(isPresented: $showingCancellationDatePicker) {
                    CancellationDatePickerView(
                        subscription: subscription,
                        cancellationDate: $cancellationDate,
                        store: store,
                        onConfirm: {
                            store.toggleCancelled(for: subscription, cancellationDate: cancellationDate)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                dismiss()
                            }
                        }
                    )
                }
            } else {
                Text("Subscription not found")
                    .foregroundColor(.white)
            }
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        return formatter.string(from: date)
    }
}

struct EditSubscriptionView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var store: SubscriptionStore
    let subscription: Subscription
    
    @State private var name: String
    @State private var startDate: Date
    @State private var monthlyPrice: String
    @State private var category: String
    
    init(store: SubscriptionStore, subscription: Subscription) {
        self.store = store
        self.subscription = subscription
        _name = State(initialValue: subscription.name)
        _startDate = State(initialValue: subscription.startDate)
        _monthlyPrice = State(initialValue: String(format: "%.2f", subscription.monthlyPrice))
        _category = State(initialValue: subscription.category)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                Form {
                    Section(header: Text("Subscription Details")
                        .foregroundColor(.gray)) {
                        TextField("Name", text: $name)
                            .foregroundColor(.white)
                        
                        DatePicker("Start Date", selection: $startDate, displayedComponents: .date)
                            .foregroundColor(.white)
                        
                        TextField("Monthly Price", text: $monthlyPrice)
                            .keyboardType(.decimalPad)
                            .foregroundColor(.white)
                        
                        Picker("Category", selection: $category) {
                            Text("Select Category").tag("")
                            ForEach(Categories.all, id: \.self) { cat in
                                Text(cat).tag(cat)
                            }
                        }
                        .foregroundColor(.white)
                    }
                    .listRowBackground(Color(red: 0.15, green: 0.15, blue: 0.15))
                }
                .scrollContentBackground(.hidden)
            }
            .preferredColorScheme(.dark)
            .navigationTitle("Edit Subscription")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveChanges()
                    }
                    .disabled(!isFormValid)
                    .foregroundColor(isFormValid ? .white : .gray)
                }
            }
        }
    }
    
    private var isFormValid: Bool {
        !name.isEmpty && !monthlyPrice.isEmpty && Double(monthlyPrice) != nil && !category.isEmpty
    }
    
    private func saveChanges() {
        guard let price = Double(monthlyPrice) else { return }
        
        var updated = subscription
        updated.name = name
        updated.startDate = startDate
        updated.monthlyPrice = price
        updated.category = category
        
        store.updateSubscription(updated)
        dismiss()
    }
}

struct CancellationDatePickerView: View {
    let subscription: Subscription
    @Binding var cancellationDate: Date
    @ObservedObject var store: SubscriptionStore
    let onConfirm: () -> Void
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 24) {
                    Text("When did you cancel this subscription?")
                        .font(.headline)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.top, 40)

                    DatePicker("Cancellation Date", selection: $cancellationDate, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .colorScheme(.dark)
                        .padding()
                        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)

                    Spacer()

                    Button {
                        onConfirm()
                        dismiss()
                    } label: {
                        Text("Confirm Cancellation")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
            .preferredColorScheme(.dark)
            .navigationTitle("Mark as Cancelled")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
}

