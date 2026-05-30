//
//  OliveCategoryView.swift
//  SimpleCapstone
//
//  Created on 1/16/26.
//

import SwiftUI

struct OliveCategoryView: View {
    let olives: [Olive]
    
    var body: some View {
        List {
            ForEach(olives) { olive in
                NavigationLink(destination: OliveDetailView(olive: olive)) {
                    OliveRowView(olive: olive)
                }
            }
        }
        .navigationTitle("Famous Olives")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct OliveRowView: View {
    let olive: Olive
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "leaf.fill")
                .font(.system(size: 24))
                .foregroundColor(.green)
                .frame(width: 40, height: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(olive.name)
                    .font(.headline)
                
                Text(olive.summary)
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
        OliveCategoryView(olives: [
            Olive(id: "nabali", name: "Nabali Olive", summary: "Test summary", description: "Test", characteristics: [], growingRegions: [], history: "Test", culturalSignificance: "Test")
        ])
    }
}
