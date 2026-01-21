//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct GridButtonPlayer: View {
    let player: Player
    let isSelected: Bool
    @ObservedObject var viewModel: GameViewModel
    let onSelect: () -> Void
   
    var body: some View {
        Button(action: {
            if !player.hasSeenWord{
                onSelect()
            }
        }
        ){
            VStack{
                ZStack{
                    RoundedRectangle(cornerRadius: 10)
                        .foregroundStyle(Color.buttonColor)
                        .scaledToFit()
                        .aspectRatio(1, contentMode: .fit)
                    
                    Image(systemName: player.iconName.rawValue)
                        .font(.largeTitle)
                        .foregroundStyle(Color.black)
                       
                }
                
                    Text(player.name)
                        .foregroundStyle(Color.buttonColor)
            }
            .opacity(player.hasSeenWord ? 0.5 : 1)
            .padding()
        }
        .disabled(player.hasSeenWord)
        
    }
}

//#Preview {
//    GridButtonPlayer(player: Player(name: "jogador 1", iconName: .cloud, hasSeenWord: false, role: .impostor), isSelected: false, onSelect: {})
//}


