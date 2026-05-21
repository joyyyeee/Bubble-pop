//
//  GameView.swift
//  BubblePop
//
//  Created by dai on 14/4/2026.
//

import SwiftUI
import Combine

struct GameView: View {
    let playerName: String
    let time:Int
    let bubbleCount: Int
    //// Use StateObject to manage the core game logic
    @StateObject var gameVW: GameViewModel
    @State private var timeRemaining = 3
    init(playerName: String, time: Int, bubblesCount: Int) {
        self.playerName = playerName
        self.time = time
        self.bubbleCount = bubblesCount
        
        //Manually initialize StateObject
        _gameVW = StateObject(wrappedValue: GameViewModel(name: playerName, time: time, bubblesCount: bubblesCount))
    }
    var body: some View {
        //// If the game ends, jump directly to the leaderboard
        if gameVW.isGameOver{
            HighScoreView()
        }else {
            //Use GeometryReader to get the actual size of the current screen to ensure the bubble doesn't jump off the screen
            GeometryReader { geometry in
                ZStack(alignment: .topLeading) {
                    if gameVW.isGameActive {
                        // First layer: Bubble layer
                        ForEach(gameVW.bubbles) { bubble in
                            Circle()
                                .fill(bubble.type.color)
                                .frame(width: bubble.radius * 2, height: bubble.radius * 2)
                                .position(bubble.position)
                                .onTapGesture {
                                    gameVW.handleBubbleClick(bubble)
                                }
                        }
                        //Bonus Feedback Layer
                        ForEach(gameVW.floatingScores) { score in
                            Text("+\(score.value)")
                                .font(.system(size: 25, weight: .bold, design: .rounded))
                                .foregroundColor(score.color)
                                .shadow(radius: 2)
                                .position(x: score.position.x, y: score.position.y - 30)
                                .transition(.asymmetric(
                                    insertion: .scale.combined(with: .opacity),
                                    removal: .move(edge: .top).combined(with: .opacity)
                                ))
                        }
                        
                        //Third layer: Game information
                        VStack {
                            HStack {
                                Text("Time: \(gameVW.remainingTime)s")
                                Spacer()
                                Text("Score: \(gameVW.score)")
                                Spacer()
                                Text("Best: \(UserDefaultsManager.shared.getHighScores().first?.highestScore ?? 0)")
                                Spacer()
                                Text("Player: \(gameVW.playerName)")
                            }
                            .padding(25)
                            .background(Color.white.opacity(0.7))
                            Spacer()
                        }
                    } else {
                        //Countdown screen before the start of the game
                        Text("\(gameVW.countdown)")
                            .font(.system(size: 100, weight: .bold))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color.white.opacity(0.8))
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                //Once the page is displayed, pass the screen width and height to the ViewModel and start preparing for the countdown
                .onAppear{
                    gameVW.startPreparation(width: geometry.size.width, height: geometry.size.height)
                }
                .onDisappear {
                    // If the player quits midway (by pressing the back button), the timer will be forcibly stopped
                    gameVW.stopGame()
                }
                .onChange(of: geometry.size) { _, newSize in
                    //Simply update the width and height values
                    gameVW.updateCanvasSize(width: newSize.width, height: newSize.height)
                }
            }
        }
    }
}
#Preview {
    GameView(playerName: "test", time: 15, bubblesCount: 15)
}
