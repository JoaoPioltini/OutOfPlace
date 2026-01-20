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
                VStack(){
                    Text("Game in progress")
                        .foregroundStyle(Color.buttonColor)
                        .font(.largeTitle)
                        .bold()
                    
                    
                    Text("Talk carefuly. Someone doesn't belong")
                        .foregroundStyle(Color.buttonColor)
                    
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
            Color.clear.frame(height: 40)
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


