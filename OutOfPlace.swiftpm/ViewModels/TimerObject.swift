import SwiftUI

@MainActor
class TimerObject: ObservableObject {
    
    let timerColor: Color
    let lenght: Int
    
    @Published var timeElapsed = 0
    @Published var isTimerRunning = false
    @Published var didFinish = false
    
    var timer: Timer? = nil
    
    init(timerColor: Color, lenght: Int) {
        self.timerColor = timerColor
        self.lenght = lenght
    }
    
    var remainingTime: Int {
        lenght - timeElapsed
    }
    
    var progress: CGFloat {
        CGFloat(timeElapsed) / CGFloat(lenght)
    }
    
    func startTimer() {
        guard !isTimerRunning else { return }
        
        didFinish = false
        isTimerRunning = true
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self else { return }
            
            // garante main actor (Playground/Swift 6)
            Task { @MainActor in
                if self.remainingTime > 0 {
                    self.timeElapsed += 1
                } else {
                    self.stopTimer()
                    
                    if !self.didFinish {
                        self.didFinish = true
                        Haptics.success()
                    }
                }
            }
        }
    }
    
    func stopTimer() {
        isTimerRunning = false
        timer?.invalidate()
        timer = nil
    }
    
    func resetTimer() {
        stopTimer()
        timeElapsed = 0
        didFinish = false
    }
}
