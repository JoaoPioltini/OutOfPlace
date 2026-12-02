//
//  File.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import Foundation
import SwiftUI




struct PrimaryButtonStyle: ButtonStyle{
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity, minHeight: 70)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.primaryBlue)
            )
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .opacity(configuration.isPressed ? 0.85 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
        
    }
}

extension ButtonStyle where Self == PrimaryButtonStyle{
    static var primary: PrimaryButtonStyle{
        return Self()
    }
}


struct CustomButtonStyle: ButtonStyle{
    var color: Color
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: 130, minHeight: 75)
            .background(color)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .opacity(configuration.isPressed ? 0.85 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
        
    }
}

extension ButtonStyle where Self == CustomButtonStyle{
    static var primaryYellow: CustomButtonStyle{
        return Self(color: Color.primaryBlue)
    }
}

extension ButtonStyle where Self == CustomButtonStyle{
    static var primaryAccent: CustomButtonStyle{
        return Self(color: .buttonColor)
    }
}

