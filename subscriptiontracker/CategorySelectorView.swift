//
//  CategorySelectorView.swift
//  subscriptiontracker
//
//  Created by Hasan on 02/01/2026.
//

import SwiftUI

struct CategorySelectorView: View {
    @ObservedObject var store: SubscriptionStore
    
    var body: some View {
        // Category selector - aligned right
        Menu {
            // Category options
            Button(action: {
                store.setSelectedCategory("")
            }) {
                HStack {
                    Text("All Categories")
                    if store.selectedCategory.isEmpty {
                        Image(systemName: "checkmark")
                    }
                }
            }
            
            ForEach(Categories.all, id: \.self) { category in
                Button(action: {
                    store.setSelectedCategory(category)
                }) {
                    HStack {
                        Text(category)
                        if store.selectedCategory == category {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            HStack(spacing: 4) {
                Text(store.selectedCategory.isEmpty ? "All Categories" : store.selectedCategory)
                    .font(.caption)
                    .foregroundColor(.gray)
                Image(systemName: "chevron.down")
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
    }
}

