//
//  SubscriptionListView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct SubscriptionListView: View {
    @ObservedObject var store: SubscriptionStore
    @State private var showingAddSubscription = false
    @State private var showingPricing = false
    @State private var selectedSubscription: Subscription?
    @State private var showingYearly = false
    @State private var animationTimer: Timer?
    
    var body: some View {
        NavigationView {
            ZStack {
                // Dark background
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        // Spacer at top for navigation bar
                        Spacer()
                            .frame(height: 0)

                        // Planet section
                        VStack(spacing: 20) {
                            PlanetView(theme: store.planetTheme)
                                .padding(.top, 10)

                            // Stats row - Subscription count left, Animated total right
                            HStack(spacing: 30) {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("\(store.activeSubscriptions.count)")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)

                                    // Category selector below count
                                    CategorySelectorView(store: store)
                                        .padding(.top, 4)
                                }

                                Spacer()

                                VStack(alignment: .trailing, spacing: 4) {
                                    if showingYearly {
                                        Text(store.formatPrice(store.totalYearlyCost))
                                            .font(.title)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .transition(.opacity.combined(with: .scale))
                                        Text("Yearly")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    } else {
                                        Text(store.formatPrice(store.totalMonthlyCost))
                                            .font(.title)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .transition(.opacity.combined(with: .scale))
                                        Text("Monthly")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 20)
                            .padding(.top, 10)
                            .animation(.easeInOut(duration: 0.5), value: showingYearly)
                        }
                        .background(Color.black)
                        .onAppear {
                            startAnimationTimer()
                        }
                        .onDisappear {
                            stopAnimationTimer()
                        }

                        // Subscription list
                        if store.subscriptions.isEmpty {
                            VStack(spacing: 12) {
                                Image(systemName: "tray")
                                    .font(.system(size: 50))
                                    .foregroundColor(.gray)
                                Text("No subscriptions yet")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text("Tap + to add your first subscription")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            .padding(.top, 60)
                        } else {
                            VStack(spacing: 0) {
                                // Active header with sort selector
                                HStack {
                                    Text("Active")
                                        .font(.headline)
                                        .foregroundColor(.gray)

                                    Spacer()

                                    Menu {
                                        ForEach(SortOption.allCases, id: \.self) { option in
                                            Button(action: {
                                                store.setSortOption(option)
                                            }) {
                                                HStack {
                                                    Text(option.rawValue)
                                                    if store.sortOption == option {
                                                        Image(systemName: "checkmark")
                                                    }
                                                }
                                            }
                                        }
                                    } label: {
                                        HStack(spacing: 4) {
                                            Text(store.sortOption.rawValue)
                                                .font(.headline)
                                                .foregroundColor(.gray)
                                            Image(systemName: "arrow.up.arrow.down")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                        }
                                    }
                                }
                                .padding(.horizontal, 20)
                                .padding(.top, 16)
                                .padding(.bottom, 12)

                                VStack(spacing: 12) {
                                    ForEach(store.activeSubscriptions) { subscription in
                                        NavigationLink(destination: SubscriptionDetailView(store: store, subscription: subscription)) {
                                            SubscriptionRowView(subscription: subscription, store: store)
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                }
                                .padding(.bottom, 20)
                            }
                        }
                    }
                }
                .scrollIndicators(.hidden)
            }
            .preferredColorScheme(.dark)
            .navigationBarTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        showingPricing = true
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: "sparkles")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.white)
                            Text("Upgrade")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                    }
                    .buttonStyle(.plain)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddSubscription = true
                    }) {
                        Image(systemName: "plus")
                            .foregroundColor(.white)
                            .font(.title3)
                            .fontWeight(.semibold)
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
            .sheet(isPresented: $showingAddSubscription) {
                AddSubscriptionView(store: store)
            }
            .sheet(isPresented: $showingPricing) {
                NavigationView {
                    PricingView(store: store)
                }
            }
        }
    }
    
    private func startAnimationTimer() {
        stopAnimationTimer() // Clean up any existing timer
        animationTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in
            withAnimation(.easeInOut(duration: 0.5)) {
                showingYearly.toggle()
            }
        }
        RunLoop.current.add(animationTimer!, forMode: .common)
    }
    
    private func stopAnimationTimer() {
        animationTimer?.invalidate()
        animationTimer = nil
    }
}

struct SubscriptionRowView: View {
    let subscription: Subscription
    @ObservedObject var store: SubscriptionStore

    var body: some View {
        HStack(spacing: 16) {
            // Icon circle
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.6), Color.pink.opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 44, height: 44)
                .overlay {
                    if ServiceIcons.hasIcon(for: subscription.name) {
                        Image(systemName: ServiceIcons.icon(for: subscription.name))
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                    } else {
                        Text(String(subscription.name.prefix(1).uppercased()))
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(subscription.name)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(subscription.renewalText)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                Text(formatRenewalDate(subscription.nextRenewalDate))
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            HStack(spacing: 8) {
                Text(store.formatPrice(subscription.monthlyPrice))
                    .font(.headline)
                    .foregroundColor(.white)
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .padding(16)
        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
        .cornerRadius(12)
        .padding(.horizontal, 20)
    }
    
    private func formatRenewalDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        return formatter.string(from: date)
    }
}

