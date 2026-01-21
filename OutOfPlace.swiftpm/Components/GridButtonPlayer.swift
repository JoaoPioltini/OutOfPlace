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
    @State private var width: CGFloat = 0
   
    var body: some View {
        Button(action: {
            if !player.hasSeenWord{
                onSelect()
            }
        }
        ){
           
                ZStack{
                    RoundedRectangle(cornerRadius: 10)
                        .foregroundStyle(Color.buttonColor)
                        .scaledToFit()
                        .aspectRatio(1, contentMode: .fit)
                                              
                    VStack{
                    
                    Image(systemName: player.iconName.rawValue)
                        .font(.system(size: width / 2))
                        .foregroundStyle(Color.black)
                        
                    
                    Text(player.name)
                        .foregroundStyle(Color.black)
                        .font(.title)
                        .padding(.top)
                        
                }
                   
                
                   
            }
            .readSize{ size in
                width = size.width
            }
            .opacity(player.hasSeenWord ? 0.5 : 1)
        }
        .disabled(player.hasSeenWord)
        
    }
}

//#Preview {
//    GridButtonPlayer(player: Player(name: "jogador 1", iconName: .cloud, hasSeenWord: false, role: .impostor), isSelected: false, onSelect: {})
//}


