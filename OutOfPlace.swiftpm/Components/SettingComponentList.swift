//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct SettingComponentList: View {
    let title: String
    let value: String
    let action: () -> Void
    let onDecrease: () -> Void
    let onIncrease: () -> Void
    @Binding var impostors: Int
    @Binding var isLabel: Bool
    
    
    var body: some View {
        VStack{
            Button(action: action){
                ZStack{
                    RoundedRectangle(cornerRadius: 10)
                        .foregroundStyle(Color.buttonColor)
                    
                    HStack{
                        Text("Players")
                            .foregroundStyle(Color.black)
                        Spacer()
                        Text("\(value)")
                            .foregroundStyle(Color.black)
                        Image(systemName: "chevron.forward")
                            .foregroundStyle(Color.black)
                    }
                    .padding(.horizontal)
                }
                .frame(maxWidth: 320, maxHeight: 80)
            }
            
            ZStack{
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(Color.buttonColor)
                HStack{
                    Text("Impostors")
                        .foregroundStyle(Color.black)
                    Spacer()
                    Button(action: onDecrease){
                        Image(systemName: "minus")
                    }
                    Text("\(impostors)")
                        .foregroundStyle(Color.black)
                    Button(action: onIncrease){
                        Image(systemName: "plus")
                    }
                }
                .padding(.horizontal)
            }
            .frame(maxWidth: 320, maxHeight: 80)
            
            ZStack{
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(Color.buttonColor)
                HStack{
                    Text("Hint for impostor")
                        .foregroundStyle(Color.black)
                    Spacer()
                    Toggle("Hint", isOn: $isLabel)

                   
                }
                .padding(.horizontal)
            }
            
            .frame(maxWidth: 320, maxHeight: 80)
            
            
        }
    }
}

#Preview {
    SettingComponentList(title: "", value: "1", action: {}, onDecrease: {}, onIncrease: {}, impostors: .constant(1), isLabel: .constant(true))
}
