//
//  GameSettingViewModel.swift
//  BubblePop
//
//  Created by dai on 14/4/2026.
//

import Combine

///ViewModel for managing game configuration
class GameSettingsViewModel: ObservableObject {
    //Set some maximum and minimum limits to facilitate later checks.
    let maxAllowedBubbles = 15
    let minAllowedBubbles = 0
    let maxAllowedTime = 60.0
    let minAllowedTime = 5.0
    
    @Published var gameTime: Double = 60.0 {
        didSet {
            //force correction
            if gameTime < minAllowedTime { gameTime = minAllowedTime }
            if gameTime > maxAllowedTime { gameTime = maxAllowedTime }
        }
    }
    
    @Published var maxBubbles: Int = 15 {
        didSet {
            // Ensure the number of bubbles is 0-15,force correction
            if maxBubbles < minAllowedBubbles { maxBubbles = minAllowedBubbles }
            if maxBubbles > maxAllowedBubbles { maxBubbles = maxAllowedBubbles }
        }
    }
}
