//
//  PricingView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct PricingView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var store: SubscriptionStore
    
    var body: some View {
        ZStack {
            // Dark gradient background matching app theme
            LinearGradient(
                colors: [
                    Color(red: 0.2, green: 0.1, blue: 0.3),
                    Color(red: 0.15, green: 0.05, blue: 0.25),
                    Color.black
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 32) {
                    // Header
                    VStack(spacing: 16) {
                        PlanetView(theme: store.planetTheme)
                            .scaleEffect(0.8)
                        
                        Text("Upgrade to Premium")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Unlock all features forever")
                            .font(.title3)
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 40)
                    
                    // Pricing card
                    VStack(spacing: 24) {
                        VStack(spacing: 12) {
                            Text("Lifetime")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            HStack(alignment: .firstTextBaseline, spacing: 4) {
                                Text(store.formatPrice(9.0))
                                    .font(.system(size: 56, weight: .bold))
                                    .foregroundColor(.white)
                            }
                            
                            Text("Pay once and enjoy forever")
                                .font(.headline)
                                .foregroundColor(.gray)
                        }
                        
                        Divider()
                            .background(Color.gray.opacity(0.3))
                        
                        // Features
                        VStack(alignment: .leading, spacing: 16) {
                            FeatureRow(icon: "checkmark.circle.fill", text: "Unlimited subscriptions")
                            FeatureRow(icon: "checkmark.circle.fill", text: "Advanced analytics & insights")
                            FeatureRow(icon: "checkmark.circle.fill", text: "Export & backup data")
                            FeatureRow(icon: "checkmark.circle.fill", text: "Priority support")
                            FeatureRow(icon: "checkmark.circle.fill", text: "All future features included")
                        }
                        .padding(.vertical, 8)
                        
                        // Purchase button
                        Button(action: {
                            // Handle purchase
                            dismiss()
                        }) {
                            Text("Upgrade Now")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color.black,
                                            Color(red: 0.15, green: 0.05, blue: 0.2)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(16)
                        }
                        .padding(.top, 8)
                    }
                    .padding(28)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color(red: 0.25, green: 0.15, blue: 0.35))
                    )
                    .padding(.horizontal, 20)
                    
                    // Terms
                    VStack(spacing: 8) {
                        Text("One-time payment • No subscriptions")
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        Text("Restore purchases available")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding(.bottom, 40)
                }
            }
        }
        .preferredColorScheme(.dark)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color.clear, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "xmark")
                        .foregroundColor(.white)
                        .font(.body)
                }
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .font(.title3)
            
            Text(text)
                .font(.body)
                .foregroundColor(.white)
            
            Spacer()
        }
    }
}


