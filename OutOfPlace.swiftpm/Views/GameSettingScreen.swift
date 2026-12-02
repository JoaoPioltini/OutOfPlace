import SwiftUI

struct GameSettingScreen: View {
    var theme: Theme
    
    @State private var players: [Player]
    @State private var impostors: Int = 1
    @State private var isLabel: Bool = false
    @State private var showPlayersScreen = false
    @State private var duration: Int = 3
    @State private var showGameScreen = false
    @Binding var returnToRoot: Bool
    @State private var animateIn = false
    @State private var animateOut = false
    
    init(theme: Theme, returnToRoot: Binding<Bool>) {
        self.theme = theme
        _players = State(initialValue: [
            Player(name: "Player 1", iconName: .sun, hasSeenWord: false, role: .civilian),
            Player(name: "Player 2", iconName: .moon, hasSeenWord: false, role: .civilian),
            Player(name: "Player 3", iconName: .heart, hasSeenWord: false, role: .civilian)
        ])
        _returnToRoot = returnToRoot
    }
    
    var body: some View {
        ZStack {
            Background()
            
            VStack {
                Spacer()
                
                SettingComponentList(
                    title: "Player",
                    value: "\(players.count)",
                    action: {
                        showPlayersScreen = true
                    },
                    onDecrease: {
                        if impostors > 1 { impostors -= 1 }
                    },
                    onIncrease: {
                        if impostors < players.count - 1 { impostors += 1 }
                    },
                    onDecreaseDuration: {
                        if duration > 1 { duration -= 1 }
                    },
                    onIncreaseDuration: {
                        if duration < 19 { duration += 1 }
                    },
                    duration: $duration,
                    impostors: $impostors,
                    isLabel: $isLabel
                )
                
                Spacer()
            }
            .opacity(animateIn ? 1 : 0)
            .scaleEffect(animateIn ? 1 : 0.98)
            .opacity(animateOut ? 0 : 1)
            .animation(.easeInOut(duration: 0.25), value: animateIn)
            .animation(.easeInOut(duration: 0.25), value: animateOut)
            .safeAreaInset(edge: .top) {
                Text("Game Settings")
                    .foregroundStyle(Color.buttonColor)
                    .font(.largeTitle)
                    .bold()
            }
            .safeAreaInset(edge: .bottom) {
                Button("Discover the word") {
                    guard canStartGame else { return }
                    withAnimation(.easeInOut(duration: 0.25)) {
                        animateOut = true
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                        showGameScreen = true
                    }
                }
                .buttonStyle(.primary)
                .disabled(!canStartGame)
                .frame(maxWidth: 320, maxHeight: 80)
            }
            .padding()
            
            NavigationLink(
                destination: PlayersScreen(players: $players),
                isActive: $showPlayersScreen
            ) {
                EmptyView()
            }
            
            NavigationLink(
                destination: GameScreen(
                    player: players,
                    theme: theme,
                    impostorCount: impostors,
                    hint: isLabel,
                    duration: duration,
                    returnToRoot: $returnToRoot
                ),
                isActive: $showGameScreen
            ) {
                EmptyView()
            }
        }
        .onChange(of: players.count) { count in
            impostors = min(max(impostors, 1), max(count - 1, 1))
        }
        .onAppear {
            animateIn = true
            animateOut = false
        }
    }
    private var canStartGame: Bool {
        GameViewModel.isValidConfiguration(
            playerCount: players.count, impostorCount: impostors,
            duration: duration, theme: theme
        )
    }
}
