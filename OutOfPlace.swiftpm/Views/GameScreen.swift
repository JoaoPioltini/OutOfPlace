import SwiftUI

struct GameScreen: View {
    @StateObject var viewModel: GameViewModel
    @State var selectedPlayer: Player? = nil
    @State private var width: CGFloat = 0
    @StateObject var timerObject: TimerObject
    
    private let adaptiveColumn = [
        GridItem(.flexible(minimum: 50)),
        GridItem(.flexible(minimum: 50))
    ]
    
    @State private var animateIn = false
    @State private var animateOut = false
    @State private var showReveal = false
    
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
                                GridButtonPlayer(
                                    player: player,
                                    isSelected: selectedPlayer?.id == player.id,
                                    viewModel: viewModel
                                ){
                                    
                                    Haptics.mediumImpact()
                                    selectedPlayer = player
                                }
                                .padding(.top)
                            }
                        }
                    }
                    .padding()
                    
                    Button("Start the game"){
                        
                        if viewModel.allPlayersHaveSee(){
                            
                            Haptics.lightImpact()
                            
                            withAnimation(.easeInOut(duration: 0.25)) {
                                animateOut = true
                            }
                            
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                                showDiscussionView = true
                            }
                            
                        } else {
                            
                            Haptics.warning()
                            showAlert = true
                        }
                    }
                    .buttonStyle(.primary)
                    .frame(maxWidth: 320, maxHeight: 80)
                    .padding(.bottom, 26)
                    .alert("Not all players saw the word", isPresented: $showAlert) {
                        Button("OK", role: .cancel) { }
                    }
                }
                .opacity(animateIn ? 1 : 0)
                .scaleEffect(animateIn ? 1 : 0.98)
                .opacity(animateOut ? 0 : 1)
                .animation(.easeInOut(duration: 0.25), value: animateIn)
                .animation(.easeInOut(duration: 0.25), value: animateOut)
                .opacity(selectedPlayer == nil ? 1.0 : 0.5)
                .animation(.easeIn(duration: 0.3), value: selectedPlayer)
                
                // 🔥 Modal Revelação
                if let player = selectedPlayer {
                    ZStack {
                        
                        Color.black.opacity(showReveal ? 0.6 : 0)
                            .ignoresSafeArea()
                        
                        VStack(spacing: 24) {
                            
                            if player.role == .impostor {
                                Text("Impostor")
                                    .foregroundStyle(Color.buttonColor)
                                    .font(.title)
                                    .bold()
                            } else {
                                Text("Civilian")
                                    .foregroundStyle(Color.buttonColor)
                                    .font(.title)
                                    .bold()
                                
                                Text(viewModel.secretWord)
                                    .foregroundStyle(Color.buttonColor)
                                    .font(.title)
                                    .multilineTextAlignment(.center)
                                    .minimumScaleFactor(0.6)
                                    .padding(.horizontal)
                            }
                            
                            Button {
                                
                                Haptics.selection()
                                
                                viewModel.markAsSeen(player: player)
                                
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    showReveal = false
                                }
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                                    selectedPlayer = nil
                                }
                                
                            } label: {
                                Text("OK")
                                    .bold()
                                    .foregroundStyle(Color.black)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.buttonColor)
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                        }
                        .padding(30)
                        .frame(maxWidth: width * 0.8)
                        .background(
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color.primaryBlue)
                        )
                        .scaleEffect(showReveal ? 1 : 0.6)
                        .opacity(showReveal ? 1 : 0)
                        .animation(
                            .interpolatingSpring(stiffness: 180, damping: 12),
                            value: showReveal
                        )
                    }
                    .onAppear {
                        Haptics.mediumImpact()
                        withAnimation(.easeInOut(duration: 0.4)) {
                            showReveal = true
                        }
                    }
                }
                
                NavigationLink(
                    destination: DiscussionView(timerObject: timerObject, viewModel: viewModel),
                    isActive: $showDiscussionView
                ) {
                    EmptyView()
                }
            }
            .readSize{ size in
                width = size.width
            }
            
            // ✅ TOPO RESTAURADO
            .safeAreaInset(edge: .top){
                VStack{
                    Text("Players")
                        .foregroundStyle(Color.buttonColor)
                        .font(.largeTitle)
                        .bold()
                    
                    Text("Click on your name and discover the word")
                        .foregroundStyle(Color.buttonColor)
                        .opacity(0.7)
                        .font(.title3)
                }
            }
            
            .navigationBarBackButtonHidden(true)
            .interactiveDismissDisabled(true)
            .onAppear {
                animateIn = true
                animateOut = false
            }
        }
    }
}
