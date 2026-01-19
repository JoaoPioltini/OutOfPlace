//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct GameSettingScreen: View {
    var theme: Theme
    @State private var players: [Player]
    @State private var impostors: Int = 1
    @State private var isLabel: Bool = false
    init(theme: Theme) {
        self.theme = theme
        _players = State(initialValue:
                            [
                                Player(name: "Player 1", iconName: .sun, hasSeenWord: false, role: .civilian),
                                Player(name: "Player 2", iconName: .moon, hasSeenWord: false, role: .civilian),
                                Player(name: "Player 3", iconName: .heart, hasSeenWord: false, role: .civilian)
                            ])
    }
    var body: some View {
        ZStack{
            Background()
            VStack{
                Text("Game Settings")
                    .foregroundStyle(Color.buttonColor)
                    .font(.largeTitle)
                    .bold()
                
                SettingComponentList(
                    title: "Player",
                    value: "\(players.count)",
                    action: {},
                    onDecrease: {
                        if impostors > 1{
                            impostors -= 1
                        }
                    },
                    onIncrease: {
                        if impostors < players.count - 1{
                            impostors += 1
                        }
                    },
                    impostors: $impostors,
                    isLabel: $isLabel
                )
                
            }
            
            
            
        }
    }
}


#Preview {
    GameSettingScreen(theme: Theme(name: "teste", image: "random", words: [""]))
}
