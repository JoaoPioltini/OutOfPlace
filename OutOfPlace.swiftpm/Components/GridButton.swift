//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import SwiftUI

struct GridButton: View {
    let theme: Theme
    let isSelected: Bool
    let onSelect: () -> Void
    var body: some View {
        Button(action: onSelect){
            VStack{
                Image(theme.image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 150)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(isSelected ? Color.green : Color.clear, lineWidth: 4)
                    )
                Text(theme.name)
                    .foregroundStyle(Color.buttonColor)
            }
        }
        
    }
}

//#Preview {
//    GridButton()
//}
