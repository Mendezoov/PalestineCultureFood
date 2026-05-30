//
//  PalestinianItem.swift
//  SimpleCapstone
//
//  Created on 1/16/26.
//

import Foundation

struct PalestinianItem: Identifiable, Codable {
    let id: String
    let name: String
    let summary: String
    let description: String
    let history: String
    let culturalSignificance: String
}
