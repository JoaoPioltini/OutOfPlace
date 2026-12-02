import SwiftUI

struct ThemesView: View {
    
    private let adaptiveColumn = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    @Binding var returnToRoot: Bool
    @State var selectedTheme: Theme?
    @State private var showAlert = false
    @State private var navigate = false
    
    @State private var animateIn = false
    
    var body: some View {
        
        ZStack {
            Background()
            
            VStack(spacing: 16) {
                
                Text("Themes")
                    .foregroundStyle(Color.buttonColor)
                    .font(.largeTitle)
                    .bold()
                
                Text("Click on the theme you want to play")
                    .foregroundStyle(Color.buttonColor)
                    .font(.title3)
                    .opacity(0.7)
                
                ScrollView {
                    LazyVGrid(columns: adaptiveColumn, spacing: 16) {
                        ForEach(Theme.all) { theme in
                            
                            GridButton(
                                systemImage: theme.systemImage,
                                name: theme.name,
                                isSelected: selectedTheme?.id == theme.id
                            ) {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    selectedTheme = theme
                                }
                            }
                        }
                    }
                }
                .padding(.top)
            }
            .padding()
            .opacity(animateIn ? 1 : 0)
            .scaleEffect(animateIn ? 1 : 0.98)
            .animation(.easeInOut(duration: 0.3), value: animateIn)
        }
        .safeAreaInset(edge: .bottom) {
            Button {
                if selectedTheme == nil {
                    showAlert = true
                } else {
                    navigate = true
                }
            } label: {
                Text("Confirm")
            }
            .buttonStyle(.primary)
            .padding(.horizontal, 24)
            .padding(.bottom, 26)
        }
        NavigationLink(
            isActive: $navigate
        ) {
            if let selectedTheme {
                GameSettingScreen(theme: selectedTheme, returnToRoot: $returnToRoot)
            } else {
                EmptyView()
            }
        } label: {
            EmptyView()
        }
        
       
        .alert("You did not select a theme", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        }
        .onAppear {
            animateIn = true
        }
    }
}
