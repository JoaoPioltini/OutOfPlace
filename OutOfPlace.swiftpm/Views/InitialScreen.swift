//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct InitialScreen: View {
    
    @State private var goToThemes = false
    @State private var animateOut = false
    
    var body: some View {
        NavigationStack{
            ZStack{
                Background()
                
                VStack{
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
                    } label:{
                        Text("Play")
                            .font(.title)
                    }
                    .buttonStyle(.primary)
                    .padding(.horizontal, .minimum(90, 150))
                }
                .opacity(animateOut ? 0 : 1)
                .scaleEffect(animateOut ? 0.98 : 1)
                .animation(.easeInOut(duration: 0.25), value: animateOut)
            }
            .navigationDestination(isPresented: $goToThemes) {
                ThemesView()
                    
            }
        }
    }
}

#Preview {
    InitialScreen()
}
