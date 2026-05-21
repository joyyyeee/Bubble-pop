//
//  UserDefaultsManager.swift
//  BubblePop
//
//  Created by dai on 19/4/2026.
//

import Foundation

class UserDefaultsManager {
    static let shared = UserDefaultsManager()
    private let key = "BubblePopHighestScores"
    
    //Read the list of scores already saved locally
    func getHighScores() -> [Player] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let player = try? JSONDecoder().decode([Player].self,from: data) else {
            return [] // If no data has been stored yet, return an empty array
        }
        return player
    }
    
    // Save player scores
    func savePlayerScore(name: String, score: Int) {
        var players = getHighScores()
        
        //Check if this player is already on the leaderboard
        if let index = players.firstIndex(where: { $0.name == name }) {
            // If a player already exists, the update will only occur if the score is higher this time
            if score > players[index].highestScore {
                players[index].highestScore = score
            }
        } else {
            // If it's a new player, create a new record
            let newPlayer = Player(name: name, highestScore: score)
            players.append(newPlayer)
            
        }
        // Sort by score from largest to smallest
        players.sort{$0.highestScore > $1.highestScore}
        
        if let data = try? JSONEncoder().encode(players) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}
