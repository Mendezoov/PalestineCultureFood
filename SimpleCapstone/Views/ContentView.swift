//
//  ContentView.swift
//  SimpleCapstone
//
//  Created by Mendez on 1/16/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var dataManager = DataManager()
    
    var body: some View {
        
        
        NavigationView {
            
            
            
            VStack(spacing: 24) {
                Spacer()
                
                Image("jerusalem")
                    .resizable()
                
                Text("Palestine Culture")
                    .foregroundColor(.green)
                    .padding()
                
                    .background(Color.black)
                    .cornerRadius(20)
                    .shadow(color: .red.opacity(5), radius: 9)
                
                
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Explore Traditional Foods & Olives")
                
                    .font(Font.headline.italic())
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .underline(true)
                    .padding()
                
                
                
                // Food Category Card
                NavigationLink(destination: FoodCategoryView(foods: dataManager.foods)) {
                    CategoryCard(
                        title: "Traditional Foods",
                        icon: "fork.knife",
                        color: .orange,
                        count: dataManager.foods.count
                    )
                }
                .buttonStyle(.plain)
                
                // Olive Category Card
                NavigationLink(destination: OliveCategoryView(olives: dataManager.olives)) {
                    CategoryCard(
                        title: "Famous Olives",
                        icon: "leaf.fill",
                        color: .green,
                        count: dataManager.olives.count
                    )
                }
                .buttonStyle(.plain)
                
                Spacer()
                
            }
            
            .padding()
            
            
        }
    }
}

struct CategoryCard: View {
    let title: String
    let icon: String
    let color: Color
    let count: Int
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 32))
                .foregroundColor(color)
                .frame(width: 50, height: 50)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.title3)
                    .fontWeight(.semibold)
                
                Text("\(count) items")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    ContentView()
}
