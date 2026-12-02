#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
check_dir=$(mktemp -d -t outofplace-checks)
check_file="$check_dir/checks.swift"
trap 'rm -rf "$check_dir"' EXIT
{
    echo 'import SwiftUI'
    cat OutOfPlace.swiftpm/Models/Player.swift
    cat OutOfPlace.swiftpm/ViewModels/GameViewModel.swift
    cat OutOfPlace.swiftpm/ViewModels/TimerObject.swift
    cat <<'SWIFT'

// Replace device haptics to count completion notifications on macOS.
@MainActor enum Haptics {
    static var completions = 0
    static func success() { completions += 1 }
}

let theme = Theme.all[0]
for count in [0, 1, 2, 11] {
    assert(!GameViewModel.isValidConfiguration(playerCount: count, impostorCount: 1, duration: 1, theme: theme))
}
for count in [3, 10] {
    assert(GameViewModel.isValidConfiguration(playerCount: count, impostorCount: 1, duration: 1, theme: theme))
    for impostors in [0, count, count + 1] {
        assert(!GameViewModel.isValidConfiguration(playerCount: count, impostorCount: impostors, duration: 1, theme: theme))
    }
}
assert(!GameViewModel.isValidConfiguration(playerCount: 3, impostorCount: 1, duration: 0, theme: theme))
assert(!GameViewModel.isValidConfiguration(playerCount: 3, impostorCount: 1, duration: 1, theme: Theme(name: "Empty", systemImage: "", words: [])))
let emptyGame = GameViewModel(players: [], theme: theme, impostorCount: 1, hint: false, duration: 1)
assert(!emptyGame.allPlayersHaveSee())
let players = (1...3).map { Player(name: "Player \($0)", iconName: .sun, hasSeenWord: false, role: .civilian) }
let game = GameViewModel(players: players, theme: theme, impostorCount: 1, hint: true, duration: 1)
assert(game.players.filter { $0.role == .impostor }.count == 1)
let impostor = game.players.first { $0.role == .impostor }!
assert(game.textFor(player: impostor) == "Hint: \(theme.name)")
for player in game.players { game.markAsSeen(player: player) }
assert(game.allPlayersHaveSee())
game.resetGame()
assert(!game.allPlayersHaveSee())
assert(game.players.filter { $0.role == .impostor }.count == 1)

let timer = TimerObject(timerColor: .blue, lenght: 1)
timer.startTimer()
timer.refresh(now: Date().addingTimeInterval(2))
assert(timer.remainingTime == 0 && timer.didFinish && !timer.isTimerRunning)
assert(Haptics.completions == 1)
timer.refresh(now: Date().addingTimeInterval(3))
assert(Haptics.completions == 1)
timer.resetTimer()
assert(timer.remainingTime == 1 && !timer.didFinish)
timer.startTimer()
timer.stopTimer()
timer.refresh(now: Date().addingTimeInterval(100))
assert(timer.remainingTime == 1 && !timer.didFinish)
let zeroTimer = TimerObject(timerColor: .blue, lenght: 0)
assert(zeroTimer.progress.isFinite)
zeroTimer.startTimer()
assert(zeroTimer.didFinish && !zeroTimer.isTimerRunning)
print("PASS: configuration boundaries, roles, hints, round reset, delayed timer, cancellation and zero duration")
SWIFT
} > "$check_file"
xcrun swift -swift-version 6 "$check_file"
