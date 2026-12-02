import SwiftUI

struct InitialScreen: View {
    
    @State private var goToThemes = false
    @State private var animateOut = false
    @State private var showHowToPlay = false
    @State private var returnToRoot = false
    var body: some View {
        NavigationStack {
            
            ZStack {
                Background()
                
                VStack(spacing: 24) {
                    
                    Image("icon")
                    
                    Text("Out Of Place")
                        .foregroundStyle(Color.primaryBlue)
                        .font(.largeTitle)
                        .bold()
                    
                    Button {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            animateOut = true
                        }
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            goToThemes = true
                        }
                    } label: {
                        Text("Play")
                            .font(.title)
                    }
                    .buttonStyle(.primary)
                    .padding(.horizontal, 120)
                    
                   
                    Button {
                        showHowToPlay = true
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "questionmark.circle")
                            Text("How To Play")
                        }
                        .font(.headline)
                        .foregroundStyle(Color.primaryBlue)
                        .padding(.vertical, 10)
                        .padding(.horizontal, 18)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.primaryBlue.opacity(0.5), lineWidth: 1)
                        )
                    }
                    
                    NavigationLink(
                        destination: ThemesView(returnToRoot: $returnToRoot),
                        isActive: $goToThemes
                    ) {
                        EmptyView()
                    }
                }
                .opacity(animateOut ? 0 : 1)
                .scaleEffect(animateOut ? 0.98 : 1)
                .animation(.easeInOut(duration: 0.25), value: animateOut)
            }
            .sheet(isPresented: $showHowToPlay) {
                HowToPlayView()
            }
            .onAppear {
                animateOut = false
            }
            .onChange(of: returnToRoot) { value in
                if value {
                    goToThemes = false
                    returnToRoot = false
                }
            }
        }
    }
}
