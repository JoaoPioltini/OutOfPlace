//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct InitialScreen: View {
    @State var navigation: Bool = false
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
                        
                    
//                    HStack{
//                        Text("How to play")
//                            .foregroundStyle(Color.buttonColor)
//                            .font(.title2)
//                        ZStack{
//                            Circle()
//                                .fill(Color.buttonColor)
//                                .frame(maxWidth: 44)
//                            Text("?")
//                                .font(.title2)
//                        }
//                        
//                    }
                    
                    NavigationLink{
                        ThemesView()
                    } label:{
                        Text("Play")
                            .font(.title)
//                            .bold()
                    }
                    .buttonStyle(.primary)
                    .padding(.horizontal, .minimum(90, 150))
                    
                }
                
            }
        }
       
        
    }
}

#Preview {
    InitialScreen()
}
