//
//  HighScoreViewModel.swift
//  BubblePop
//
//  Created by dai on 14/4/2026.
//

import Combine
/// The ViewModel for the leaderboard interface is responsible for retrieving the stored scores and displaying them on the screen.
class HighScoreViewModel: ObservableObject{
    //This array stores all the players to be displayed.
    @Published var scores: [Player] = []
    init() {
        //Load the score as soon as the interface appears
        loadScores()
    }
    
    /// Reread the latest leaderboard data from UserDefaultsManager
    func loadScores() {
        self.scores = UserDefaultsManager.shared.getHighScores() // Functionality separation: ViewModel requests data from Manager
    }
}




