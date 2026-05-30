//
//  FoodDetailView.swift
//  SimpleCapstone
//
//  Created on 1/16/26.
//

import SwiftUI

struct FoodDetailView: View {
    let food: Food
    
    var imageName: String {
        food.id == "musakhan" ? "musakhan" : "maqluba"
    }
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text(food.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Palestinian Traditional Food")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                // Food Image
                Image(imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: 250)
                    .clipped()
                    .cornerRadius(12)
                    .padding(.horizontal)
                
                Divider()
                
                // Summary Section
                SectionView(title: "Summary", icon: "doc.text") {
                    Text(food.summary)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                // Description Section
                SectionView(title: "Description", icon: "book") {
                    Text(food.description)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                // Ingredients Section
                SectionView(title: "Ingredients", icon: "list.bullet") {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(food.ingredients, id: \.self) { ingredient in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "circle.fill")
                                    .font(.system(size: 6))
                                    .foregroundColor(.orange)
                                    .padding(.top, 6)
                                Text(ingredient)
                                    .font(.body)
                            }
                        }
                    }
                }
                
                // History Section
                SectionView(title: "History", icon: "clock") {
                    Text(food.history)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                // Cultural Significance Section
                SectionView(title: "Cultural Significance", icon: "heart.fill") {
                    Text(food.culturalSignificance)
                        .font(.body)
                        .foregroundColor(.primary)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle(food.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SectionView<Content: View>: View {
    let title: String
    let icon: String
    let content: Content
    
    init(title: String, icon: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.icon = icon
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.orange)
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
            }
            
            content
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

#Preview {
    NavigationView {
        FoodDetailView(food: Food(
            id: "musakhan",
            name: "Musakhan",
            summary: "Test summary",
            description: "Test description",
            ingredients: ["Ingredient 1", "Ingredient 2"],
            history: "Test history",
            culturalSignificance: "Test cultural significance"
        ))
    }
}
