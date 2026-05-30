//
//  DataManager.swift
//  SimpleCapstone
//
//  Created on 1/16/26.
//

import Foundation
import Combine

class DataManager: ObservableObject {
    @Published var foods: [Food] = []
    @Published var olives: [Olive] = []
    
    init() {
        loadData()
    }
    
    private func loadData() {
        // Try loading from data subdirectory first, then root
        var url = Bundle.main.url(forResource: "palestinian_items", withExtension: "json", subdirectory: "data")
        if url == nil {
            url = Bundle.main.url(forResource: "palestinian_items", withExtension: "json")
        }
        
        guard let finalUrl = url,
              let data = try? Data(contentsOf: finalUrl) else {
            print("Error: Could not load palestinian_items.json")
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let palestinianData = try decoder.decode(PalestinianData.self, from: data)
            self.foods = palestinianData.foods
            self.olives = palestinianData.olives
        } catch {
            print("Error decoding JSON: \(error)")
        }
    }
}
