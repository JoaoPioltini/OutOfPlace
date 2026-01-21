//
//  Player.swift
//  OutOfPlace
//
//  Created by João Pedro Pioltini de Oliveira on 16/01/26.
//

import Foundation

struct Player: Identifiable, Equatable{
    var id = UUID()
    var name: String
    var iconName: PlayerIcon
    var hasSeenWord: Bool
    var role: PlayerRole
    
}

struct Theme: Identifiable{
    var id = UUID()
    var name: String
    var image: String
    let words: [String]
}


struct Game{
    let theme: Theme
    var hint: Bool
    var duration: Int
    var playes: [Player]
}

enum PlayerRole{
    case impostor
    case civilian
}

enum PlayerIcon: String {
    case sun = "sun.max"
    case moon = "moon"
    case sailboat = "sailboat"
    case stand = "figure.stand"
    case heart = "heart"
    case cloud = "cloud"
}

extension Theme{
    static let places = Theme(
        name: "Lugares",
        image: "places",
        words: ["Ponte", "Hospital"],
        
        )
    static let characters = Theme(
            name: "Personagens",
            image: "characters",
            words: ["Mickey", "Fiona"]
        )
        
    static let hobbies = Theme(
            name: "Hobbies",
            image: "hobbies",
            words: ["Dançar"]
        )
        
    static let animals = Theme(
            name: "Animais",
            image: "animals",
            words: ["Gorila"]
        )

    static let random = Theme(
        name: "Random",
        image: "random",
        words: [places, characters, hobbies, animals].compactMap{ $0.name}
        )
    static let all: [Theme] = [
            .places,
            .characters,
            .hobbies,
            .animals,
            .random
        ]
        
}
