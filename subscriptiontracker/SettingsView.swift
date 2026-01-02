//
//  SettingsView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var store: SubscriptionStore
    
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
                
                Form {
                    Section(header: Text("Currency")
                        .foregroundColor(.gray)) {
                        Picker("Currency", selection: $store.selectedCurrency) {
                            ForEach(currencies, id: \.0) { code, name in
                                Text(name).tag(code)
                            }
                        }
                        .foregroundColor(.white)
                        .onChange(of: store.selectedCurrency) { oldValue, newValue in
                            store.setCurrency(newValue)
                        }
                    }
                    .listRowBackground(Color(red: 0.15, green: 0.15, blue: 0.15))
                }
                .scrollContentBackground(.hidden)
            }
            .preferredColorScheme(.dark)
            .navigationTitle("Settings")
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }
}

