//
//  File.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import Foundation

import SwiftUI

struct Background: View {
    var body: some View {
        ZStack{
//            
            if #available(iOS 17.0, *) {
                Color(Color.backgroundColor)
                    .ignoresSafeArea()
            } else {
                // Fallback on earlier versions
            }
            
            Image("background2")
                .resizable()
                .ignoresSafeArea()
                
               
        }
        
    }
}

#Preview {
    Background()
}


