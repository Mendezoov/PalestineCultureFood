//
//  Olive.swift
//  SimpleCapstone
//
//  Created on 1/16/26.
//

import Foundation

struct Olive: Identifiable, Codable {
    let id: String
    let name: String
    let summary: String
    let description: String
    let characteristics: [String]
    let growingRegions: [String]
    let history: String
    let culturalSignificance: String
}
