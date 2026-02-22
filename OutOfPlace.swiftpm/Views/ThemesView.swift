//
//  ThemesView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct ThemesView: View {
    
    private let adaptiveColumn = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    @State var selectedTheme: Theme?
    @State var showAlert = false
    @State var navigate = false
    
    // animação sutil
    @State var animateIn = false
    @State var animateOut = false
    
    var body: some View {
        NavigationStack {
            
            ZStack {
                Background()
                
                VStack {
                    Text("Themes")
                        .foregroundStyle(Color.buttonColor)
                        .font(.largeTitle)
                        .bold()
                    
                    Text("click on the theme you want to play")
                        .foregroundStyle(Color.buttonColor)
                        .font(.title3)
                        .opacity(0.7)
                    
                    ScrollView {
                        LazyVGrid(columns: adaptiveColumn, spacing: 16) {
                            ForEach(Theme.all) { theme in
                                GridButton(
                                    image: theme.image,
                                    name: theme.name,
                                    isSelected: selectedTheme?.id == theme.id
                                ) {
                                    selectedTheme = theme
                                }
                            }
                        }
                    }
                    .padding()
                }
                .opacity(animateIn ? 1 : 0)
                .scaleEffect(animateIn ? 1 : 0.98)
                .opacity(animateOut ? 0 : 1)
                .animation(.easeInOut(duration: 0.25), value: animateIn)
                .animation(.easeInOut(duration: 0.25), value: animateOut)
            }
            .safeAreaInset(edge: .bottom) {
                Button {
                    if selectedTheme == nil {
                        showAlert = true
                    } else {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            animateOut = true
                        }
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            navigate = true
                        }
                    }
                } label: {
                    Text("Confirm")
                }
                .buttonStyle(.primary)
                .padding(.horizontal, 24)
                .padding(.bottom, 26)
            }
            .navigationDestination(isPresented: $navigate) {
                if let selectedTheme {
                    GameSettingScreen(theme: selectedTheme)
                }
            }
            .alert("You did not select a theme", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            }
            .onAppear {
                animateIn = true
                animateOut = false
            }
        }
    }
}

#Preview {
    ThemesView()
}
