//
//  File.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 19/01/26.
//

import Foundation


@MainActor
final class GameViewModel: ObservableObject{
    static let minimumPlayers = 3
    static let maximumPlayers = 10

    static func isValidConfiguration(playerCount: Int, impostorCount: Int, duration: Int, theme: Theme) -> Bool {
        (minimumPlayers...maximumPlayers).contains(playerCount)
            && impostorCount >= 1 && impostorCount < playerCount
            && duration > 0 && !theme.words.isEmpty
    }

    var isValidConfiguration: Bool {
        Self.isValidConfiguration(playerCount: players.count, impostorCount: impostorCount, duration: duration, theme: theme)
    }

    @Published var players: [Player]
    @Published var secretWord: String
    let theme: Theme
    let impostorCount: Int
    let hint: Bool
    let duration: Int
    
    init(players: [Player], theme: Theme, impostorCount: Int, hint: Bool, duration: Int) {
        self.players = players
        self.theme = theme
        self.impostorCount = impostorCount
        self.hint = hint
        self.secretWord = theme.words.randomElement() ?? ""
        self.duration = duration
        
        distributeRoles()
    }
    
    private func distributeRoles(){
        for i in players.indices{
            players[i].role = .civilian
            players[i].hasSeenWord = false
        }
        
        guard isValidConfiguration else { return }

        let shuffled = players.indices.shuffled()
        let impostor = shuffled.prefix(impostorCount)
        
        for i in impostor{
            players[i].role = .impostor
        }
    }
    
    func textFor(player: Player) -> String{
        if player.role == .impostor{
            return hint ? "Hint: \(theme.name)" : "Voce é o impostor"
        }
        else{
            return secretWord
        }
    }
    
    func markAsSeen(player: Player){
        if let index = players.firstIndex(where: {
            $0.id == player.id }){
            players[index].hasSeenWord = true
        }
    }
    
    func allPlayersHaveSee() -> Bool{
        isValidConfiguration && players.allSatisfy{
            $0.hasSeenWord
        }
        
    }
    
    func resetGame(){
        secretWord = theme.words.randomElement() ?? ""
        
        for i in players.indices{
            players[i].hasSeenWord = false
            players[i].role = .civilian
        }
        
        distributeRoles()
        
    }
    
}
