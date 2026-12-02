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

struct Theme: Identifiable {
    let id = UUID()
    let name: String
    let systemImage: String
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

enum PlayerIcon: String, CaseIterable {
    case sun = "sun.max"
    case moon = "moon"
    case cloud = "cloud"
    case heart = "heart"
    case flame = "flame"
    case bolt = "bolt"
    case star = "star"
    case leaf = "leaf"
    case hare = "hare"
    case tortoise = "tortoise"
}

extension Theme {
    private static let categories: [Theme] = [
        Theme(name: "Places",
              systemImage: "building.2.fill",
              words: ["Hospital", "Airport", "School"]),
        
        Theme(name: "Food",
              systemImage: "fork.knife",
              words: ["Pizza", "Burger", "Sushi"]),
        
        Theme(name: "Nature",
              systemImage: "leaf.fill",
              words: ["Forest", "Desert", "Beach"]),
        
        Theme(name: "Activities",
              systemImage: "gamecontroller.fill",
              words: ["Soccer", "Swimming", "Tennis"])
    ]
    static let all: [Theme] = categories + [
        Theme(name: "Random",
              systemImage: "shuffle",
              words: categories.flatMap(\.words))
    ]
}
