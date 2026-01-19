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
            .background(Color.primaryBlue)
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
