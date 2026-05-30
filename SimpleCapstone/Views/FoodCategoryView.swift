//
//  FoodCategoryView.swift
//  SimpleCapstone
//
//  Created on 1/16/26.
//

import SwiftUI

struct FoodCategoryView: View {
    let foods: [Food]
    
    var body: some View {
        List {
            ForEach(foods) { food in
                NavigationLink(destination: FoodDetailView(food: food)) {
                    FoodRowView(food: food)
                }
            }
        }
        .navigationTitle("Traditional Foods")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct FoodRowView: View {
    let food: Food
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "fork.knife")
                .font(.system(size: 24))
                .foregroundColor(.orange)
                .frame(width: 40, height: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(food.name)
                    .font(.headline)
                
                Text(food.summary)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationView {
        FoodCategoryView(foods: [
            Food(id: "musakhan", name: "Musakhan", summary: "Test summary", description: "Test", ingredients: [], history: "Test", culturalSignificance: "Test")
        ])
    }
}
