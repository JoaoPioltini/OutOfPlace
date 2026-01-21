//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 20/01/26.
//

import SwiftUI

struct DiscussionView: View {
    @StateObject var timerObject: TimerObject
    @StateObject var viewModel: GameViewModel
    @State var showFinishedView = false
    @State var resetGame = false
    

    var body: some View {
        NavigationStack{
            ZStack{
                Background()
                VStack{
                    
                    TimerView(timerObject: timerObject)
                    
                    HStack{
                        Image(systemName: "ellipsis.message")
                            .foregroundStyle(Color.buttonColor)
                            .font(.title2)
                        Text("Discussion phase")
                            .foregroundStyle(Color.buttonColor)
                            .font(.title2)
                        
                    }
                    Text("One or more players **are impostors.**")
                        .foregroundStyle(Color.buttonColor)
                        .font(.title3)
                    Text("They are tryng to blend it!")
                        .foregroundStyle(Color.buttonColor)
                        .font(.title3)
                       

                }
            }
            NavigationLink(
                destination: InitialScreen(),
                isActive: $showFinishedView
            ) {
                EmptyView()
            }
            
            NavigationLink(
                destination: GameScreen(player: viewModel.players, theme: viewModel.theme, impostorCount: viewModel.impostorCount, hint: viewModel.hint, duration: viewModel.duration),
                isActive: $resetGame
            ) {
                EmptyView()
            }
        }
        .safeAreaInset(edge: .top){
            VStack{
                Text("Game in progress")
                    .foregroundStyle(Color.buttonColor)
                    .font(.largeTitle)
                    .bold()
                
                
                Text("Talk carefuly. Someone doesn't belong")
                    .foregroundStyle(Color.buttonColor)
                    .font(.title3)
                    .opacity(0.7)
                
                   
            }
        }
        .safeAreaInset(edge: .bottom){
            HStack(spacing: 20){
                Button("Play again"){
                    viewModel.resetGame()
                    resetGame = true
                }
                
                .buttonStyle(.primaryYellow)
                //
                
                Button("Finished the game"){
                    showFinishedView = true
                }
                
                .buttonStyle(.primaryAccent)
                
                
            }
//            .padding(.bottom)
        }
       
        .onAppear(){
            timerObject.startTimer()
        }
        .onDisappear(){
            timerObject.stopTimer()
            timerObject.resetTimer()
        }
        
    }
}

#Preview {
    DiscussionView(timerObject: TimerObject(timerColor: .blueTimeColor, lenght: 180), viewModel: GameViewModel(players: [], theme: Theme(name: "", image: "", words:[]), impostorCount: 1, hint: false, duration: 1), showFinishedView: false, resetGame: false)
}


