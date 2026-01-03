//
//  AddSubscriptionView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct AddSubscriptionView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var store: SubscriptionStore

    @State private var name: String = ""
    @State private var startDate: Date = Date()
    @State private var monthlyPrice: String = ""
    @State private var category: String = ""
    @State private var showingSuggestions = false
    @State private var suggestions: [ServiceDefinition] = []
    @FocusState private var nameFieldFocused: Bool
    
    var body: some View {
        NavigationView {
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
                    VStack(spacing: 20) {
                        // Header
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Add Subscription")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                Text("Track your spending")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                nameFieldFocused = true
                            }
                        }

                        // Subscription details card
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Subscription Details")
                                .font(.headline)
                                .foregroundColor(.gray)

                            VStack(alignment: .leading, spacing: 16) {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Name")
                                        .font(.caption)
                                        .foregroundColor(.gray)

                                    TextField("Netflix, Spotify, etc.", text: $name)
                                        .foregroundColor(.white)
                                        .padding(12)
                                        .background(Color(red: 0.2, green: 0.1, blue: 0.3))
                                        .cornerRadius(8)
                                        .focused($nameFieldFocused)
                                        .onChange(of: name) { newValue in
                                            suggestions = ServiceDefinitions.search(query: newValue)
                                            showingSuggestions = !suggestions.isEmpty && nameFieldFocused
                                        }
                                        .onChange(of: nameFieldFocused) { newValue in
                                            if newValue {
                                                suggestions = ServiceDefinitions.search(query: name)
                                                showingSuggestions = !suggestions.isEmpty
                                            } else {
                                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                                                    showingSuggestions = false
                                                }
                                            }
                                        }

                                    if showingSuggestions {
                                        VStack(spacing: 1) {
                                            ForEach(suggestions, id: \.name) { service in
                                                SuggestionRow(service: service) {
                                                    name = service.name
                                                    category = service.category
                                                    showingSuggestions = false
                                                    nameFieldFocused = false
                                                }
                                            }
                                        }
                                        .background(Color(red: 0.2, green: 0.1, blue: 0.3))
                                        .cornerRadius(8)
                                    }
                                }

                                Divider()
                                    .background(Color.gray.opacity(0.3))

                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Monthly Price")
                                        .font(.caption)
                                        .foregroundColor(.gray)

                                    TextField("0.00", text: $monthlyPrice)
                                        .keyboardType(.decimalPad)
                                        .foregroundColor(.white)
                                        .padding(12)
                                        .background(Color(red: 0.2, green: 0.1, blue: 0.3))
                                        .cornerRadius(8)
                                }

                                Divider()
                                    .background(Color.gray.opacity(0.3))

                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Start Date")
                                        .font(.caption)
                                        .foregroundColor(.gray)

                                    DatePicker("", selection: $startDate, displayedComponents: .date)
                                        .datePickerStyle(.compact)
                                        .foregroundColor(.white)
                                        .padding(8)
                                        .background(Color(red: 0.2, green: 0.1, blue: 0.3))
                                        .cornerRadius(8)
                                }

                                Divider()
                                    .background(Color.gray.opacity(0.3))

                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Category")
                                        .font(.caption)
                                        .foregroundColor(.gray)

                                    Picker("Category", selection: $category) {
                                        Text("Select Category").tag("")
                                        ForEach(Categories.all, id: \.self) { cat in
                                            Text(cat).tag(cat)
                                        }
                                    }
                                    .foregroundColor(.white)
                                    .padding(8)
                                    .background(Color(red: 0.2, green: 0.1, blue: 0.3))
                                    .cornerRadius(8)
                                }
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
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.clear, for: .navigationBar)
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
                        saveSubscription()
                    }
                    .disabled(!isFormValid)
                    .foregroundColor(isFormValid ? .white : .gray)
                }
            }
            .overlay(alignment: .bottom) {
                // Save button at bottom
                if isFormValid {
                    Button(action: {
                        saveSubscription()
                    }) {
                        Text("Add Subscription")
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
            }
        }
    }
    
    private var isFormValid: Bool {
        !name.isEmpty && !monthlyPrice.isEmpty && Double(monthlyPrice) != nil && !category.isEmpty
    }
    
    private func saveSubscription() {
        guard let price = Double(monthlyPrice) else { return }

        let subscription = Subscription(
            name: name,
            startDate: startDate,
            monthlyPrice: price,
            category: category
        )

        store.addSubscription(subscription)
        dismiss()
    }
}

struct SuggestionRow: View {
    let service: ServiceDefinition
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                // Icon
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.purple.opacity(0.6), Color.pink.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 32, height: 32)
                    .overlay {
                        if ServiceIcons.hasIcon(for: service.name) {
                            Image(systemName: ServiceIcons.icon(for: service.name))
                                .font(.system(size: 16))
                                .foregroundColor(.white)
                        } else {
                            Text(String(service.name.prefix(1).uppercased()))
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }
                    }

                Text(service.name)
                    .foregroundColor(.white)
                Spacer()
                Text(service.category)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color(red: 0.1, green: 0.1, blue: 0.1))
        }
    }
}

