import XCTest
import SwiftUI
@testable import OutOfPlace

@MainActor
final class GameViewModelTests: XCTestCase {
    private let theme = Theme(name: "Test", systemImage: "star", words: ["Apple", "Pear"])

    private func makeGame(count: Int = 5, impostors: Int = 2, hint: Bool = true) -> GameViewModel {
        let players = (0..<count).map {
            Player(name: "Player \($0)", iconName: .sun, hasSeenWord: false, role: .civilian)
        }
        return GameViewModel(players: players, theme: theme, impostorCount: impostors, hint: hint, duration: 1)
    }

    func testConfigurationAcceptsPlayerAndImpostorBoundaries() {
        for count in [3, 10] {
            for impostors in [1, count - 1] {
                XCTAssertTrue(GameViewModel.isValidConfiguration(playerCount: count, impostorCount: impostors, duration: 1, theme: theme))
            }
        }
    }

    func testConfigurationRejectsInvalidCountsAndMissingContent() {
        for count in [0, 1, 2, 11] {
            XCTAssertFalse(GameViewModel.isValidConfiguration(playerCount: count, impostorCount: 1, duration: 1, theme: theme))
        }
        for impostors in [-1, 0, 3, 4] {
            XCTAssertFalse(GameViewModel.isValidConfiguration(playerCount: 3, impostorCount: impostors, duration: 1, theme: theme))
        }
        for duration in [0, -1] {
            XCTAssertFalse(GameViewModel.isValidConfiguration(playerCount: 3, impostorCount: 1, duration: duration, theme: theme))
        }
        let empty = Theme(name: "Empty", systemImage: "star", words: [])
        XCTAssertFalse(GameViewModel.isValidConfiguration(playerCount: 3, impostorCount: 1, duration: 1, theme: empty))
    }

    func testDistributionAssignsExactRolesAndAWordFromTheme() {
        let game = makeGame()
        XCTAssertEqual(game.players.filter { $0.role == .impostor }.count, 2)
        XCTAssertEqual(game.players.filter { $0.role == .civilian }.count, 3)
        XCTAssertTrue(theme.words.contains(game.secretWord))
        XCTAssertTrue(game.players.allSatisfy { !$0.hasSeenWord })
    }

    func testRevealingEveryoneIsRequiredAndUnknownPlayerDoesNotCount() {
        let game = makeGame()
        XCTAssertFalse(game.allPlayersHaveSee())
        let unknown = Player(name: "Unknown", iconName: .sun, hasSeenWord: false, role: .civilian)
        game.markAsSeen(player: unknown)
        XCTAssertTrue(game.players.allSatisfy { !$0.hasSeenWord })
        for player in game.players.dropLast() { game.markAsSeen(player: player) }
        XCTAssertFalse(game.allPlayersHaveSee())
        game.markAsSeen(player: game.players.last!)
        XCTAssertTrue(game.allPlayersHaveSee())
    }

    func testEmptyOrAllImpostorGameCannotStart() {
        let empty = makeGame(count: 0, impostors: 1)
        XCTAssertFalse(empty.allPlayersHaveSee())
        let invalid = makeGame(count: 3, impostors: 3)
        for player in invalid.players { invalid.markAsSeen(player: player) }
        XCTAssertFalse(invalid.allPlayersHaveSee())
    }

    func testImpostorOnlyReceivesHintWhenEnabled() {
        let game = makeGame()
        let impostor = game.players.first { $0.role == .impostor }!
        let civilian = game.players.first { $0.role == .civilian }!
        XCTAssertEqual(game.textFor(player: impostor), "Hint: Test")
        XCTAssertEqual(game.textFor(player: civilian), game.secretWord)
        let withoutHint = makeGame(hint: false)
        let otherImpostor = withoutHint.players.first { $0.role == .impostor }!
        XCTAssertEqual(withoutHint.textFor(player: otherImpostor), "Voce é o impostor")
        XCTAssertNotEqual(withoutHint.textFor(player: otherImpostor), withoutHint.secretWord)
    }

    func testResetPreservesPlayersAndConfigurationButClearsReveals() {
        let game = makeGame()
        let originalIDs = game.players.map(\.id)
        let originalNames = game.players.map(\.name)
        for player in game.players { game.markAsSeen(player: player) }
        game.resetGame()
        XCTAssertEqual(game.players.map(\.id), originalIDs)
        XCTAssertEqual(game.players.map(\.name), originalNames)
        XCTAssertTrue(game.players.allSatisfy { !$0.hasSeenWord })
        XCTAssertFalse(game.allPlayersHaveSee())
        XCTAssertEqual(game.players.filter { $0.role == .impostor }.count, 2)
        XCTAssertTrue(theme.words.contains(game.secretWord))
    }

    func testRandomContainsTheWordsOfEveryCategory() {
        let random = Theme.all.first { $0.name == "Random" }
        XCTAssertNotNil(random)
        let categories = Theme.all.filter { $0.name != "Random" }
        XCTAssertEqual(random?.words, categories.flatMap(\.words))
        XCTAssertFalse(random?.words.isEmpty ?? true)
    }
}

@MainActor
final class TimerObjectTests: XCTestCase {
    func testDelayedRefreshAccountsForElapsedTime() {
        let timer = TimerObject(timerColor: .blue, lenght: 10)
        timer.startTimer()
        defer { timer.stopTimer() }
        timer.refresh(now: Date().addingTimeInterval(2.1))
        XCTAssertEqual(timer.remainingTime, 8)
        XCTAssertEqual(timer.timeElapsed, 2)
        XCTAssertEqual(timer.progress, 0.2, accuracy: 0.001)
        XCTAssertFalse(timer.didFinish)
    }

    func testExpiryFinishesImmediatelyAndDoesNotKeepCounting() {
        let timer = TimerObject(timerColor: .blue, lenght: 10)
        timer.startTimer()
        timer.refresh(now: .distantFuture)
        XCTAssertEqual(timer.remainingTime, 0)
        XCTAssertEqual(timer.progress, 1)
        XCTAssertTrue(timer.didFinish)
        XCTAssertFalse(timer.isTimerRunning)
        timer.refresh(now: .distantPast)
        timer.startTimer()
        XCTAssertEqual(timer.remainingTime, 0)
        XCTAssertTrue(timer.didFinish)
        XCTAssertFalse(timer.isTimerRunning)
    }

    func testStopIgnoresLaterRefresh() {
        let timer = TimerObject(timerColor: .blue, lenght: 10)
        timer.startTimer()
        timer.stopTimer()
        timer.refresh(now: .distantFuture)
        XCTAssertEqual(timer.remainingTime, 10)
        XCTAssertFalse(timer.didFinish)
        XCTAssertFalse(timer.isTimerRunning)
    }

    func testResetAllowsAnotherRound() {
        let timer = TimerObject(timerColor: .blue, lenght: 10)
        timer.startTimer()
        timer.refresh(now: .distantFuture)
        timer.resetTimer()
        XCTAssertEqual(timer.timeElapsed, 0)
        XCTAssertEqual(timer.remainingTime, 10)
        XCTAssertFalse(timer.didFinish)
        timer.startTimer()
        XCTAssertTrue(timer.isTimerRunning)
        timer.stopTimer()
    }

    func testRepeatedStartDoesNotRestartCountdown() {
        let timer = TimerObject(timerColor: .blue, lenght: 10)
        timer.startTimer()
        defer { timer.stopTimer() }
        timer.refresh(now: Date().addingTimeInterval(3.1))
        timer.startTimer()
        XCTAssertEqual(timer.remainingTime, 7)
        XCTAssertTrue(timer.isTimerRunning)
    }

    func testZeroAndNegativeDurationsAreSafe() {
        for duration in [0, -1] {
            let timer = TimerObject(timerColor: .blue, lenght: duration)
            XCTAssertTrue(timer.progress.isFinite)
            timer.startTimer()
            XCTAssertEqual(timer.remainingTime, 0)
            XCTAssertTrue(timer.didFinish)
            XCTAssertFalse(timer.isTimerRunning)
        }
    }
}
