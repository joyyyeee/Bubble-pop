//
//  BubbleModel.swift
//  BubblePop
//
//  Created by dai on 19/4/2026.
//

/// Defines bubble variations based on the game specifications in Table 1
import SwiftUI
enum BubbleType {
    case red, pink, green, blue, black
    
    // The score represented by each bubble
    var gamePoints: Int {
        switch self {
        case .red: return 1
        case .pink: return 2
        case .green: return 5
        case .blue: return 8
        case .black: return 10
        }
    }
    
    // Probability of bubble appearance
    var probability: Double {
        switch self {
        case .red: return 0.4
        case .pink: return 0.3
        case .green: return 0.15
        case .blue: return 0.1
        case .black: return 0.05
        }
    }
    
    //The color of the bubbles
    var color: Color {
        switch self {
        case .red: return .red
        case .pink: return .pink
        case .green: return .green
        case .blue: return .blue
        case .black: return .black
        }
    }
    
    //Methods for randomly generating bubbles
    static func getRandomType() -> BubbleType {
        let rand = Double.random(in: 0...1)
        if rand < 0.4 {
            return .red
        }else if rand < 0.7{
            return .pink
        }else if rand < 0.85 {
            return .green
        }else if rand < 0.95 {
            return .blue
        }else {
            return .black
        }
    }
}

/// Represents a single bubble instance on the game screen
/// Conforming to Identifiable allows easy iteration in SwiftUI ForEach
struct Bubble: Identifiable {
    let id = UUID()
    let type: BubbleType
    var position: CGPoint
    let radius: CGFloat
}
