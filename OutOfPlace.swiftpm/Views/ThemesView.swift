//
//  SwiftUIView.swift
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
    
    var body: some View {
        NavigationStack{
            ZStack{
                Background()
                    ScrollView{
                        LazyVGrid(columns: adaptiveColumn, spacing: 16){
                            ForEach(Theme.all){ theme in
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
                
                    
                
            }
            .safeAreaInset(edge: .top){
                VStack{
                    Text("Themes")
                        .foregroundStyle(Color.buttonColor)
                        .font(.largeTitle)
                        .bold()
                    Text("click on the theme you want to play")
                        .foregroundStyle(Color.buttonColor)
                        .font(.title3)
                        .opacity(0.7)
                       
                     
                    
                      
                }
            }
            
//
            .safeAreaInset(edge: .bottom){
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
            }
        }
    }
}
    
    #Preview {
        ThemesView()
    }
