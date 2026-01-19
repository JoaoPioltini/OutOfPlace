//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct ThemesView: View {
    private let adaptiveColumn = [
        GridItem(.adaptive(minimum: 150))
    ]
    @State var selectedTheme: Theme?
    
    var body: some View {
        NavigationStack{
            ZStack{
                Background()
                
                VStack{
                    Text("Themes")
                        .foregroundStyle(Color.buttonColor)
                        .font(.largeTitle)
                        .bold()
                    Text("click on the theme you want to play")
                        .foregroundStyle(Color.buttonColor)
                    
                    ScrollView{
                        LazyVGrid(columns: adaptiveColumn, spacing: 20){
                            ForEach(Theme.all){ theme in
                                GridButton(
                                    theme: theme,
                                    isSelected: selectedTheme?.id == theme.id
                                ) {
                                    selectedTheme = theme
                                    
                                }
                            }
                        }
                        Spacer()
                        
                        NavigationLink(){
                            if let selectedTheme{
                                GameSettingScreen(theme: selectedTheme)
                            }
                        }
                        label:{
                            Text("Confirm")
                        }
                        .buttonStyle(.primary)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 26)
                        
                        Spacer()
                        
                    }
                    .safeAreaInset(edge: .top) {
                        Color.clear.frame(height: 25)
                    }
                }
            }
        }
    }
}
    
    #Preview {
        ThemesView()
    }
