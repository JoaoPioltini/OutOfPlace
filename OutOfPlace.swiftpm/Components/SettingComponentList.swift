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
    let onDecreaseDuration: () -> Void
    let onIncreaseDuration: () -> Void
    @Binding var duration: Int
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
                            .font(.title2)
                            .foregroundStyle(Color.black)
                    }
                    
                    
                    Text("\(impostors)")
                        .foregroundStyle(Color.black)
                    Button(action: onIncrease){
                        Image(systemName: "plus")
                            .font(.title2)
                            .foregroundStyle(Color.black)
                            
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
                    Toggle("Hint for impostor", isOn: $isLabel)
                        .labelsHidden()
                        .accessibilityIdentifier("settings.hint")

                   
                }
                .padding(.horizontal)
            }
            .frame(maxWidth: 320, maxHeight: 80)
            
            ZStack{
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(Color.buttonColor)
                HStack{
                    Text("Duration")
                        .foregroundStyle(Color.black)
                    Spacer()
                    
                    Button(action: onDecreaseDuration){
                        Image(systemName: "minus")
                            .font(.title2)
                            .foregroundStyle(Color.black)
                    }
                    
                    Text("\(duration)")
                        .foregroundStyle(Color.black)
                    Button(action: onIncreaseDuration){
                        Image(systemName: "plus")
                            .font(.title2)
                            .foregroundStyle(Color.black)
                            
                    }
                    

                   
                }
                .padding(.horizontal)
            }
            
            .frame(maxWidth: 320, maxHeight: 80)
            
            
        }
    }
}

#Preview {
    SettingComponentList(title: "", value: "1", action: {}, onDecrease: {}, onIncrease: {}, onDecreaseDuration: {}, onIncreaseDuration: {}, duration: .constant(5), impostors: .constant(1), isLabel: .constant(true))
}
