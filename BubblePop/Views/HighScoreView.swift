//
//  HighScoreView.swift
//  BubblePop
//
//  Created by dai on 14/4/2026.
//

import SwiftUI

struct HighScoreView: View {
    //Used to return to the main interface when the button is clicked
    @Environment(\.dismiss) var dismiss
    //Connect to highScoreViewModel to get player score data
    @StateObject var highScoreViewModel = HighScoreViewModel()
    
    var body: some View {
        VStack {
            //Leaderboard Title
            Text("Score Board")
                .font(.largeTitle)
                .bold()
                .padding()
            
            //Check if there are any score records; if not, display an empty status.
            if highScoreViewModel.scores.isEmpty {
                //Empty status display
                VStack(spacing: 20) {
                    Image(systemName: "trophy.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                    
                    Text("No scores yet. Go play!")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
            } else {
                //Score list: Displays player names and highest scores
                List(highScoreViewModel.scores) { player in
                    HStack {
                        Text(player.name)
                            .font(.headline)
                        Spacer()
                        Text("\(player.highestScore)")
                            .foregroundColor(.blue)
                    }
                    .padding(.vertical, 5)
                }
            }
            //Return to content view Button
            Button {
                dismiss()//Click to return to the content view
            } label: {
                Image(systemName: "house.fill")
                    .font(.largeTitle)
            }
        }
        .onAppear {
            //Refresh the data every time you enter this page
            highScoreViewModel.loadScores()
        }
    }
}

#Preview {
    HighScoreView()
}
