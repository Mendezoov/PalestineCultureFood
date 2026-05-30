//
//  Food.swift
//  SimpleCapstone
//
//  Created on 1/16/26.
//

import Foundation

struct Food: Identifiable, Codable {
    let id: String
    let name: String
    let summary: String
    let description: String
    let ingredients: [String]
    let history: String
    let culturalSignificance: String
}
