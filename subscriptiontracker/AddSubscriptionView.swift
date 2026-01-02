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
            .navigationTitle("Add Subscription")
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
                        saveSubscription()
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

