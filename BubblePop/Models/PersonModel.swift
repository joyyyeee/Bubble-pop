//
//  PersonModel.swift
//  BubblePop
//
//  Created by dai on 19/4/2026.
//

import Foundation
/// Represents a player and their best score
/// Conforms to Codable for easy saving to UserDefaults
struct Player: Identifiable, Codable {
    var id = UUID()
    let name: String
    var highestScore: Int
}



