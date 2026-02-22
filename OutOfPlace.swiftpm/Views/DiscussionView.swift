import SwiftUI

struct DiscussionView: View {
    @Environment(\.dismiss) private var dismiss
    
    @StateObject var timerObject: TimerObject
    @StateObject var viewModel: GameViewModel
    
    @State private var resetGame = false
    @State private var goToInitial = false
    
    @State private var showResetAlert = false
    @State private var showFinishAlert = false
    
    @State private var fadeOut = false
    
    var body: some View {
        NavigationStack{
            ZStack {
                Background()
                
                VStack {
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
                    
                    Text("They are trying to blend in!")
                        .foregroundStyle(Color.buttonColor)
                        .font(.title3)
                }
                .opacity(fadeOut ? 0 : 1)
                .animation(.easeInOut(duration: 0.4), value: fadeOut)
            }
            .navigationDestination(isPresented: $goToInitial) {
                InitialScreen()
                    .navigationBarBackButtonHidden(true)
            }
            .navigationDestination(isPresented: $resetGame) {
                GameScreen(
                    player: viewModel.players,
                    theme: viewModel.theme,
                    impostorCount: viewModel.impostorCount,
                    hint: viewModel.hint,
                    duration: viewModel.duration
                )
                .navigationBarBackButtonHidden(true)
            }
        }
        .safeAreaInset(edge: .top){
            VStack{
                Text("Game in progress")
                    .foregroundStyle(Color.buttonColor)
                    .font(.largeTitle)
                    .bold()
                
                Text("Talk carefully. Someone doesn't belong.")
                    .foregroundStyle(Color.buttonColor)
                    .font(.title3)
                    .opacity(0.7)
            }
        }
        .safeAreaInset(edge: .bottom){
            HStack(spacing: 20){
                
                Button{
                    showResetAlert = true
                } label:{
                    Text("Play again")
                        .foregroundStyle(Color.black)
                }
                .buttonStyle(.primaryYellow)
                
                Button{
                    showFinishAlert = true
                } label:{
                    Text("Finished the game")
                        .foregroundStyle(Color.black)
                }
                .buttonStyle(.primaryAccent)
            }
            .padding(.bottom)
        }
        .alert("Restart the game?", isPresented: $showResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Restart") {
                withAnimation {
                    fadeOut = true
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    viewModel.resetGame()
                    resetGame = true
                }
            }
        }
        .alert("Finish the match?", isPresented: $showFinishAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Finish", role: .destructive) {
                withAnimation {
                    fadeOut = true
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    goToInitial = true
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .interactiveDismissDisabled(true)
        .onAppear{
            timerObject.startTimer()
        }
        .onDisappear{
            timerObject.stopTimer()
            timerObject.resetTimer()
        }
    }
}
