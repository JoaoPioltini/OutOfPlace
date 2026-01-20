//
//  SwiftUIView.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 20/01/26.
//

import SwiftUI

struct TimerView: View {
    @StateObject var timerObject: TimerObject
    
    
    var body: some View {
        VStack{
            Text(displayTime(timerObject.remainingTime))
                .monospacedDigit()
                .font(.system(size: 100))
                .foregroundStyle(timerObject.timerColor)
                .bold()
                .contentTransition(.numericText())
                .animation(.linear, value: timerObject.remainingTime)
        }
       
    }
    
    func displayTime(_ totalSeconds: Int) -> String{
        let minutes = totalSeconds / 60
        let seconds = totalSeconds  % 60
        return String(format: "%01d:%02d", minutes, seconds)
    }
}


#Preview {
    
    TimerView(
        timerObject: TimerObject(timerColor: .red, lenght: 120)
    )
}

