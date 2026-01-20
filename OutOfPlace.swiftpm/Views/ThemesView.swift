//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct ThemesView: View {
    private let adaptiveColumn = [
                GridItem(.flexible(minimum: 50, maximum: .infinity)),
                GridItem(.flexible(minimum: 50, maximum: .infinity))
        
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
                                    image: theme.image, name: theme.name,
                                    isSelected: selectedTheme?.id == theme.id
                                ) {
                                    selectedTheme = theme
                                    
                                }
                            }
                        }
                        .padding()
                       
                        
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
            .safeAreaInset(edge: .top){
                Color.clear.frame(height: 40)
            }
        }
    }
}
    
    #Preview {
        ThemesView()
    }
