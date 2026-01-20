//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 19/01/26.
//

import SwiftUI

struct PlayerCardView: View {
    @Binding var player: Player
    var body: some View {
        ZStack{
            Color.primaryBlue
            VStack{
                ZStack{
                    RoundedRectangle(cornerRadius: 10)
                        .foregroundStyle(Color.buttonColor)
                        .frame(width: 100, height: 100)
                        .padding()
                    VStack{
                        Image(systemName: player.iconName.rawValue)
                            .font(.title)
                            .padding(2)
                        Text(player.name)
                    }
                }
                
                Text("Word")
                    .padding(.bottom)
                    .bold()
                
            }
        }
        .frame(width: 150, height: 150)
        
    }
}

#Preview {
    PlayerCardView(player: .constant(Player(name: "jogador 1", iconName: .cloud, hasSeenWord: false, role: .civilian)))
}
