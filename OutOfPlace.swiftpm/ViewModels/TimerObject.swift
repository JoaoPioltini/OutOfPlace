import SwiftUI

@MainActor
final class TimerObject: ObservableObject {
    let timerColor: Color
    let lenght: Int

    @Published private(set) var timeElapsed = 0
    @Published private(set) var isTimerRunning = false
    @Published private(set) var didFinish = false

    private var timer: Timer?
    private var deadline: Date?
    private var runID: UUID?

    init(timerColor: Color, lenght: Int) {
        self.timerColor = timerColor
        self.lenght = max(0, lenght)
    }

    var remainingTime: Int { max(0, lenght - timeElapsed) }

    var progress: CGFloat {
        lenght > 0 ? CGFloat(timeElapsed) / CGFloat(lenght) : 1
    }

    func startTimer() {
        guard !isTimerRunning, !didFinish else { return }
        let id = UUID()
        runID = id
        deadline = Date().addingTimeInterval(TimeInterval(remainingTime))
        isTimerRunning = true
        refresh()
        guard isTimerRunning else { return }

        let timer = Timer(timeInterval: 0.2, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self, self.runID == id else { return }
                self.refresh()
            }
        }
        self.timer = timer
        RunLoop.main.add(timer, forMode: .common)
    }

    // Reconcile with the deadline after delayed ticks or app suspension.
    func refresh(now: Date = Date()) {
        guard isTimerRunning, let deadline else { return }
        let remaining = min(lenght, max(0, Int(ceil(deadline.timeIntervalSince(now)))))
        timeElapsed = lenght - remaining
        if remaining == 0 {
            stopTimer()
            didFinish = true
            Haptics.success()
        }
    }

    func stopTimer() {
        isTimerRunning = false
        runID = nil
        deadline = nil
        timer?.invalidate()
        timer = nil
    }

    func resetTimer() {
        stopTimer()
        timeElapsed = 0
        didFinish = false
    }
}
