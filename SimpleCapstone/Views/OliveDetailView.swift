//
//  OliveDetailView.swift
//  SimpleCapstone
//
//  Created on 1/16/26.
//

import SwiftUI

struct OliveDetailView: View {
    let olive: Olive
    
    var imageName: String {
        olive.id == "nabali" ? "nabaliOlive" : "souriOlive"
    }
    
    var body: some View {
        ScrollView (showsIndicators: false){
            VStack(alignment: .leading, spacing: 24) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text(olive.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Palestinian Olive Variety")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                // Olive Image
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
                OliveSectionView(title: "Summary", icon: "doc.text") {
                    Text(olive.summary)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                // Description Section
                OliveSectionView(title: "Description", icon: "book") {
                    Text(olive.description)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                // Characteristics Section
                OliveSectionView(title: "Characteristics", icon: "list.bullet") {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(olive.characteristics, id: \.self) { characteristic in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "circle.fill")
                                    .font(.system(size: 6))
                                    .foregroundColor(.green)
                                    .padding(.top, 6)
                                Text(characteristic)
                                    .font(.body)
                            }
                        }
                    }
                }
                
                // Growing Regions Section
                OliveSectionView(title: "Growing Regions", icon: "map.fill") {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(olive.growingRegions, id: \.self) { region in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "location.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(.green)
                                    .padding(.top, 4)
                                Text(region)
                                    .font(.body)
                            }
                        }
                    }
                }
                
                // History Section
                OliveSectionView(title: "History", icon: "clock") {
                    Text(olive.history)
                        .font(.body)
                        .foregroundColor(.primary)
                }
                
                // Cultural Significance Section
                OliveSectionView(title: "Cultural Significance", icon: "heart.fill") {
                    Text(olive.culturalSignificance)
                        .font(.body)
                        .foregroundColor(.primary)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle(olive.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct OliveSectionView<Content: View>: View {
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
                    .foregroundColor(.green)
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
        OliveDetailView(olive: Olive(
            id: "nabali",
            name: "Nabali Olive",
            summary: "Test summary",
            description: "Test description",
            characteristics: ["Characteristic 1", "Characteristic 2"],
            growingRegions: ["Region 1", "Region 2"],
            history: "Test history",
            culturalSignificance: "Test cultural significance"
        ))
    }
}
