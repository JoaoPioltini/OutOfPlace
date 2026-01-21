//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 20/01/26.
//

import SwiftUI

struct TimerView: View {
    @StateObject var timerObject: TimerObject
    @State private var width: CGFloat = 0
    
    var body: some View {
        ZStack{
            Circle()
                .stroke(lineWidth: width / 10)
                .foregroundStyle(timerObject.timerColor.opacity(0.4))
            
            Circle()
                .trim(from: 0.0, to: min(1-timerObject.progress, 1.0))
                .stroke(timerObject.timerColor.gradient, style: StrokeStyle(
                    lineWidth: 30,
                    lineCap: .round,
                    lineJoin: .miter))
                .rotationEffect(.degrees(-90))
                .shadow(radius: 2)
                
            
            Circle()
            
            Circle()
                .stroke(lineWidth: width / 20)
                .foregroundStyle(Color(uiColor: .systemBackground))
                .shadow(color: timerObject.timerColor.opacity(0.6), radius: 5)
                .frame(width: width / 8)
                .offset(x: -width / 1.88)
                .rotationEffect(.degrees(90.0 - 360 * timerObject.progress))
            
         
            Text(displayTime(timerObject.remainingTime))
                .monospacedDigit()
                .font(.system(size: width / 3))
                .foregroundStyle(timerObject.timerColor)
                .bold()
                .contentTransition(.numericText())
            
        }
        .readSize{ size in
            width = size.width
        }
        .padding(width / 8)
        .animation(.linear, value: timerObject.remainingTime)
        
    }
    
    func displayTime(_ totalSeconds: Int) -> String{
        let minutes = totalSeconds / 60
        let seconds = totalSeconds  % 60
        return String(format: "%01d:%02d", minutes, seconds)
    }
}


#Preview {
    
    TimerView(
        timerObject: TimerObject(timerColor: .blueTimeColor, lenght: 120)
    )
}

