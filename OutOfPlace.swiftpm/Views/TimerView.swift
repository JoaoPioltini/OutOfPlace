import SwiftUI

struct TimerView: View {
    @ObservedObject var timerObject: TimerObject
    @State private var width: CGFloat = 0
    @State private var blink = false
    
    var body: some View {
        ZStack{
            
            Circle()
                .stroke(lineWidth: width / 10)
                .foregroundStyle(
                    timerObject.didFinish
                    ? Color.red.opacity(blink ? 0.8 : 0.3)
                    : timerObject.timerColor.opacity(0.4)
                )
            
            Circle()
                .trim(from: 0.0, to: min(1 - timerObject.progress, 1.0))
                .stroke(
                    timerObject.didFinish
                    ? AnyShapeStyle(Color.red)
                    : AnyShapeStyle(timerObject.timerColor.gradient),
                    style: StrokeStyle(
                        lineWidth: width / 10,
                        lineCap: .round,
                        lineJoin: .miter
                    )
                )
                .rotationEffect(.degrees(-90))
                .shadow(radius: 2)
            
            Circle()
            
            Circle()
                .stroke(lineWidth: width / 20)
                .foregroundStyle(Color(uiColor: .systemBackground))
                .shadow(color: timerObject.timerColor.opacity(0.6), radius: 5)
                .frame(width: width / 8)
                .offset(x: -(width / 2 + width / 25))
                .rotationEffect(.degrees(90.0 - 360 * timerObject.progress))
            

            Text(displayTime(timerObject.remainingTime))
                .monospacedDigit()
                .font(.system(size: width / 3))
                .foregroundStyle(
                    timerObject.didFinish ? .red : timerObject.timerColor
                )
                .bold()
                .contentTransition(.numericText())
        }
        .scaleEffect(0.9)
        .readSize { size in
            width = size.width
        }
        .padding(width / 12)
        .animation(.linear, value: timerObject.remainingTime)
        
        .onChange(of: timerObject.didFinish) { finished in
            if finished {
                withAnimation(
                    .easeInOut(duration: 0.3)
                        .repeatCount(3, autoreverses: true)
                ) {
                    blink.toggle()
                }
            }
        }
    }
    
    func displayTime(_ totalSeconds: Int) -> String{
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%01d:%02d", minutes, seconds)
    }
}

#Preview {
    TimerView(
        timerObject: TimerObject(
            timerColor: .blueTimeColor,
            lenght: 120
        )
    )
}
