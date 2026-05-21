//
//  SettingsView.swift
//  BubblePop
//
//  Created by dai on 14/4/2026.
//

import SwiftUI

struct SettingsView: View {
    //Use the configuration passed from the main interface to ensure that the modified values ​​are saved
    @ObservedObject var settingView : GameSettingsViewModel
    
    var body: some View {
        //White card container
        VStack(alignment: .leading, spacing: 15) {
            Text("Settings")
                .font(.title)
                .bold()
            
            //Maximum bubble setting
            VStack(alignment: .leading, spacing: 5) {
                Text("Maximum bubbles")
                HStack {
                    //Binding is used for type conversion.
                    Slider(value: Binding(
                        get: { Double(settingView.maxBubbles) },
                        set: { settingView.maxBubbles = Int($0) }
                    ), in: 0...15, step: 1)
                    
                    Text("\(Int(settingView.maxBubbles))")
                        .frame(width: 25)
                }
            }
            
            //Set game time
            VStack(alignment: .leading, spacing: 5) {
                Text("Game time")
                HStack {
                    Slider(value: $settingView.gameTime, in: 5...60, step: 1)
                    
                    Text("\(Int(settingView.gameTime))")
                        .frame(width: 25)
                }
            }
        }
        .padding(25)
        .background(Color.white)
        .cornerRadius(25) //Rounded corners
        .shadow(radius: 10) //shadow
        .padding(30) //Spacing from the edge of the screen
    }
}

#Preview {
    SettingsView(settingView: GameSettingsViewModel())
}
