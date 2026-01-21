//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 19/01/26.
//

import SwiftUI

struct GameScreen: View {
    @StateObject var viewModel: GameViewModel
    @State var selectedPlayer: Player? = nil
    @StateObject var timerObject: TimerObject
    
    private let adaptiveColumn = [
        GridItem(.flexible(minimum: 50)),
        GridItem(.flexible(minimum: 50))
        
    ]
     
    @State private var viewOpacity: Double = 1.0
    
    init(
        player: [Player],
        theme: Theme,
        impostorCount: Int,
        hint: Bool,
        duration: Int
    ){
        _viewModel = StateObject(
            wrappedValue: GameViewModel(
                players: player,
                theme: theme,
                impostorCount: impostorCount,
                hint: hint,
                duration: duration
            ))
        
        _timerObject = StateObject(
            wrappedValue: TimerObject(
                timerColor: .blueTimeColor,
                lenght: duration * 60))
    }
    
    @State var showDiscussionView: Bool = false
    @State var showAlert: Bool = false
    
   
    
    var body: some View {
        NavigationStack{
            ZStack{
                Background()
                VStack(spacing: 0){
                    
                    ScrollView{
                        LazyVGrid(columns: adaptiveColumn, spacing: 0){
                            ForEach(viewModel.players){ player in
                                ZStack{
                                    GridButtonPlayer(player: player, isSelected: selectedPlayer?.id == player.id, viewModel: viewModel){
                                        selectedPlayer = player
                                        
                                    }
                                    
                                }
                            }
                            
                        }
                    }
                    Button("Vote"){
                        if viewModel.allPlayersHaveSee(){
                            showDiscussionView = true
                        }
                        else{
                            showAlert = true
                        }
                    }
                    .buttonStyle(.primary)
                    .frame(maxWidth: 320, maxHeight: 80)
                    .padding(.bottom, 26)
                    .alert("Not all players saw the", isPresented: $showAlert) {
                               Button("OK", role: .cancel) { }
                           }
                    
                }
                .opacity(selectedPlayer == nil ? 1.0 : 0.5)
                .animation(.easeIn(duration: 0.3), value: selectedPlayer)
                .safeAreaInset(edge: .top){
                    Color.clear.frame(height: 40)
                }
                
                if let player = selectedPlayer{
                    ZStack{
                        RoundedRectangle(cornerRadius: 15)
                            .foregroundStyle(Color.primaryBlue)
                        VStack{
                            if player.role == .impostor{
                                Text("Impostor")
                                    .foregroundStyle(Color.buttonColor)
                                    .font(.title)
                                    .bold()
                                if viewModel.hint{
                                    Text("Hint: " + viewModel.textFor(player: player))
                                        .foregroundStyle(Color.buttonColor)
                                        .font(.title)
                                }
                                
                            }
                            else{
                                Text("Civilian")
                                    .foregroundStyle(Color.buttonColor)
                                    .font(.title)
                                    .bold()
                                Text(viewModel.secretWord)
                                    .foregroundStyle(Color.buttonColor)
                                    .font(.title)
                            }
                            Button("OK"){
                                viewModel.markAsSeen(player: player)
                                selectedPlayer = nil
                            }
                            .background(Color.buttonColor)
                            .cornerRadius(15)
                        }
                    }
                    .frame(width: 200, height: 200)
                }
                NavigationLink(
                    destination: DiscussionView(timerObject: timerObject, viewModel: viewModel),
                    isActive: $showDiscussionView
                ) {
                    EmptyView()
                }
            }
            .safeAreaInset(edge: .top){
                VStack{
                    Text("Players")
                        .foregroundStyle(Color.buttonColor)
                        .font(.largeTitle)
                        .bold()
                    
                    
                    Text("Click on yout name and discover the word")
                        .foregroundStyle(Color.buttonColor)
                        .opacity(0.7)
                        .font(.title3)
                }
                
            }
        }
    }
}

#Preview {
    GameScreen(
        player: [
            Player(
                name: "Jogador 1",
                iconName: .cloud,
                hasSeenWord: false,
                role: .impostor
            ),
            Player(
                name: "Jogador 2",
                iconName: .cloud,
                hasSeenWord: false,
                role: .civilian
            )
        ],
        theme: Theme(
            name: "Teste",
            image: "random",
            words: ["Praia", "Hospital", "Escola"]
        ),
        impostorCount: 1,
        hint: true, duration: 3
    )
}


