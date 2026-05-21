//
//  ContentView.swift
//  BubblePop
//
//  Created by dai on 14/4/2026.
//

import SwiftUI

struct ContentView: View {
    //Record the name entered by the player
    @State private var name: String = ""
    // Set global data using StateObject to ensure data is not lost when switching interfaces
    @StateObject var settingView = GameSettingsViewModel()
    // Control the display status of the settings pop-up
    @State private var showingSettings = false
    var body: some View {
        ZStack {
            NavigationStack {
                VStack(spacing: 30) {
                    //Game Name
                    Text("BubblePop")
                        .font(.system(size: 50, weight: .black, design: .rounded))
                        .foregroundColor(.blue)
                    
                    //Name input area
                    VStack(alignment: .leading) {
                        Text("Enter Your Name:")
                            .font(.headline)
                        TextField("Player Name", text: $name)
                            .textFieldStyle(.roundedBorder)
                            .padding(.bottom)
                    }
                    .padding(.horizontal, 40)
                    
                    // Button navigation area
                    // Start Game Button: Jump to and pass settings parameters
                    NavigationLink(destination: GameView(
                        playerName: name,
                        time: Int(settingView.gameTime),
                        bubblesCount: settingView.maxBubbles
                    )){
                        Image(systemName: "play.circle.fill")
                            .font(.system(size: 50))
                            .foregroundColor(name.isEmpty ? .gray : .pink)
                    }
                    .disabled(name.isEmpty) //If no name is entered, the button will be grayed out and cannot be clicked.
                    
                    HStack(spacing: 60) {
                        // Button B: Enter Settings
                        Button {
                            showingSettings = true
                        } label: {
                            Image(systemName: "gearshape")
                                .font(.system(size: 50))
                                .foregroundColor(.pink)
                        }
                        
                        //Leaderboard button: Jump to HighScoreView
                        NavigationLink {
                            HighScoreView()
                        } label: {
                            Image(systemName: "trophy.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.pink)
                        }
                    }
                }
                .padding()
            }
            .disabled(showingSettings) //When the display settings pop-up window is active, the background is not clickable
            .overlay {
                if showingSettings {
                    // Background darkening effect
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                        .onTapGesture { showingSettings = false }
                    //Specific settings View
                    SettingsView(settingView: settingView)
                }
            }
        }
    }
    
}

#Preview {
    ContentView()
}
