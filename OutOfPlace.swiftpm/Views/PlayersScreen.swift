//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 19/01/26.
//

import SwiftUI

struct PlayersScreen: View {
    @Binding var players: [Player]
    @State private var editingPlayerID: UUID? = nil
    @State private var editedName: String = ""
    var body: some View {
        ZStack{
            Background()
            VStack(spacing: 8){
                VStack{
                    Image(systemName: "person.3")
                        .font(.largeTitle)
                        .foregroundStyle(Color.buttonColor)
                    Text("\(players.count)")
                        .font(.largeTitle)
                        .foregroundStyle(Color.buttonColor)
                }
             
                
                    ForEach(players) { player in
                        ZStack{
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundStyle(Color.buttonColor)
                            
                            HStack{
                                Image(systemName: "person")
                                    .foregroundStyle(Color.black)
                                
                                if editingPlayerID == player.id {
                                    TextField("Name", text: $editedName)
                                        .textFieldStyle(.roundedBorder)
                                        .onSubmit {
                                            if let index = players.firstIndex(where: { $0.id == player.id }) {
                                                players[index].name = editedName
                                            }
                                            editingPlayerID = nil
                                        }
                                } else {
                                    Text(player.name)
                                        .foregroundStyle(.black)
                                }
                                Spacer()
                                
                                Button{
                                    editingPlayerID = player.id
                                    editedName = player.name
                                }
                                label:{
                                    Image(systemName: "pencil")
                                        .foregroundStyle(Color.black)
                                }
                                
                            }
                            .padding(.horizontal)
                        }
                        .frame(maxWidth: 320, maxHeight: 80)
                    }
                
                
                Button{
                    players.append(Player(name: "Player \(players.count + 1)", iconName: .stand, hasSeenWord: false, role: .civilian))
                   
                }
                label:{
                    ZStack{
                        Circle()
                            .foregroundStyle(Color.buttonColor)
                            .frame(width: 44, height: 44)
                        
                        Image(systemName: "plus")
                            .foregroundStyle(Color.black)
                    }
                    .padding(.top)
                }
                
                Spacer()
            }
            .padding(.top)
            
            .safeAreaInset(edge: .top){
                Color.clear.frame(height: 40)
            }
         
        }
    }
}

#Preview {
    PlayersScreen(players: .constant([Player(name: "jogador 1", iconName: .cloud, hasSeenWord: false, role: .impostor),
                                      Player(name: "jogador 2", iconName: .cloud, hasSeenWord: false, role: .impostor)]))
}


