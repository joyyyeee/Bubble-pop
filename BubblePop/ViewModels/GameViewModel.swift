//
//  GameViewModel.swift
//  BubblePop
//
//  Created by dai on 19/4/2026.
//

import SwiftUI
import Combine
class GameViewModel: ObservableObject {
    //time left
    @Published var remainingTime: Int
    //Current score
    @Published var score: Int = 0
    //Array of bubbles displayed on the screen
    @Published var bubbles: [Bubble] = []
    //Player Name
    @Published var playerName: String
    //The color of the previously clicked bubble
    @Published var lastBubbleColor: BubbleType?
    //timer
    private var timer: Timer?
    //Determine if the game is over
    @Published var isGameOver: Bool = false
    //Determine if a game is in progress
    @Published var isGameActive = false
    //3 seconds left before the start of the game
    @Published var countdown = 3
    var maxBubbles: Int
    private var screenWidth: CGFloat = 0.0
    private var screenHeight: CGFloat = 0.0
    //Back up the initial time for easy game reset
    private var initialTime: Int
    
    init(name: String, time: Int, bubblesCount: Int) {
        self.playerName = name
        self.remainingTime = time
        self.maxBubbles = bubblesCount
        self.initialTime = time
    }
    
    //Preparation phase: Handle the 3-second countdown at the start and reset all data
    func startPreparation(width: CGFloat, height: CGFloat) {
        // Stop any old timers
        timer?.invalidate()
        
        // Reset the game state to ensure a clean start every time
        self.screenWidth = width
        self.screenHeight = height
        self.countdown = 3
        self.isGameActive = false
        self.score = 0
        self.bubbles = []
        self.isGameOver = false
        self.remainingTime = self.initialTime
        
        //Start the countdown timer
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] t in
            DispatchQueue.main.async {
                guard let self = self else {
                    t.invalidate()
                    return
                }
                
                if self.countdown > 1 {
                    self.countdown -= 1
                } else {
                    t.invalidate() // Countdown ended
                    self.isGameActive = true
                    self.startGame(width: width, height: height)
                }
            }
        }
    }
    
    /// Start timing now, triggering once every second
    func startGame(width: CGFloat, height: CGFloat) {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) {[weak self]_ in
            DispatchQueue.main.async {
                self?.eachSecond()
            }
        }
    }
    
    private func eachSecond() {
        
        if remainingTime > 0 {
            remainingTime -= 1
            //The bubble refreshes every second
            refreshBubbles(width: screenWidth, height: screenHeight)
        } else {
            stopGame()
        }
    }
    
    func stopGame() {
        timer?.invalidate()
        timer = nil
        // Game over, save the score to the leaderboard
        UserDefaultsManager.shared.savePlayerScore(name: playerName, score: score)
        DispatchQueue.main.async {
            self.isGameOver = true
        }
    }
    
    //Animation for floating fractions displayed on the screen
    struct FloatingScore: Identifiable {
        let id = UUID()
        let value: Int
        let position: CGPoint
        let color: Color
    }
    
    @Published var floatingScores: [FloatingScore] = []
    
    func handleBubbleClick(_ clickBubble: Bubble) {
        //Scoring Calculation Logic
        var addScores = Double(clickBubble.type.gamePoints)
        
        //Combo Bonus: If the color is the same as the previous one, score 1.5 times.
        if clickBubble.type == lastBubbleColor {
            addScores *= 1.5
        }
        
        // Rounding and adding points
        score += Int(addScores.rounded())
        let finalPoints = Int(addScores.rounded())
        
        // Generate a new floating score label
        let newFloatingScore = FloatingScore(
            value: finalPoints,
            position: clickBubble.position,
            color: (clickBubble.type == lastBubbleColor) ? .yellow : .black
        )
        
        self.floatingScores.append(newFloatingScore)
        
        // Make the score label disappear after 0.8 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            withAnimation {
                self.floatingScores.removeAll(where: { $0.id == newFloatingScore.id })
            }
        }
        
        // Update the color of the last click
        lastBubbleColor = clickBubble.type
        
        // Remove the clicked bubbles from the array
        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
            if let index = bubbles.firstIndex(where: { $0.id == clickBubble.id }) {
                bubbles.remove(at: index)
            }
        }
    }
    //Check if the new position will collide with existing bubbles
    func isOverlapping(newPos: CGPoint, existingBubbles: [Bubble]) -> Bool {
        for b in existingBubbles {
            //Calculate the distance between the centers of two circles
            let distance = sqrt(pow(newPos.x - b.position.x, 2) + pow(newPos.y - b.position.y, 2))
            //If the distance is less than the sum of the two radii, it means they overlap.
            if distance < (b.radius * 2 + 10) { return true }
        }
        return false
    }
    
    /// Refresh the bubbles every second: randomly delete some and add others
    func refreshBubbles(width: CGFloat, height: CGFloat) {
        //Performing operations in local variables first prevents UI refresh.
        var tempBubbles = self.bubbles
        
        //Randomly remove a portion of the existing bubbles.
        if !tempBubbles.isEmpty {
            let removeCount = Int.random(in: 0...(tempBubbles.count / 2))
            for _ in 0..<removeCount {
                if !tempBubbles.isEmpty {
                    tempBubbles.remove(at: Int.random(in: 0..<tempBubbles.count))
                }
            }
        }
        
        //Fill in the new bubbles until the target number of randomly generated bubbles is reached
        let targetCount = Int.random(in: 0...maxBubbles)
        while tempBubbles.count < targetCount {
            if let newBubble = createNewBubble(screenWidth: width, screenHeight: height, currentBubbles: tempBubbles) {
                tempBubbles.append(newBubble)
            } else {
                break
            }
        }
        //Calculate the time that has passed
        let elapsedTime = initialTime - remainingTime
        //Define the base range and growth coefficient
        let dynamicRange = 15 + (Double(elapsedTime) * 2)
        for i in 0..<tempBubbles.count {
            let moveX = CGFloat.random(in: -dynamicRange...dynamicRange)
            let moveY = CGFloat.random(in: -dynamicRange...dynamicRange)
            
            let nextX = max(30, min(width - 30, tempBubbles[i].position.x + moveX))
            let nextY = max(150, min(height - 150, tempBubbles[i].position.y + moveY))
            let nextPos = CGPoint(x: nextX, y: nextY)
            
            //Create a temporary array to exclude the current bubble for collision detection
            var otherBubbles = tempBubbles
            otherBubbles.remove(at: i)
            
            //The position is updated only when the new positions do not overlap
            if !isOverlapping(newPos: nextPos, existingBubbles: otherBubbles) {
                tempBubbles[i].position = nextPos
            }
        }
        withAnimation(.linear(duration: 0.9)) {
            self.bubbles = tempBubbles
        }
    }
    
    //Try to generate a new bubble that does not overlap
    func createNewBubble(screenWidth: CGFloat, screenHeight: CGFloat, currentBubbles: [Bubble]) -> Bubble? {
        var attempts = 0
        let radius: CGFloat = 30
        guard screenWidth > 100 && screenHeight > 300 else {
            return nil
        }
        /// A maximum of 20 attempts to find an empty space
        while attempts < 20 {
            let randomX = CGFloat.random(in: radius...(screenWidth-radius))
            let randomY = CGFloat.random(in: 150...(screenHeight - 150))//// Avoid the score display area at the top
            let newPos = CGPoint(x: randomX, y: randomY)
            
            if !isOverlapping(newPos: newPos, existingBubbles: currentBubbles) {
                return Bubble(type: BubbleType.getRandomType(), position: newPos, radius: radius)
            }
            attempts += 1
        }
        return nil
    }
    //update the width and height values
    func updateCanvasSize(width: CGFloat, height: CGFloat) {
        self.screenWidth = width
        self.screenHeight = height
    }
}

