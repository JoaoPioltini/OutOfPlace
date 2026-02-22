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
    
    static let places = Theme(
        name: "Places",
        image: "places",
        words: [
            "Bridge", "Hospital", "Cemetery", "Airport", "School",
            "Mall", "Beach", "Restaurant", "Library", "Stadium",
            "Museum", "Cinema", "Park", "Police Station", "Fire Station",
            "Hotel", "Supermarket", "Subway", "Farm", "Castle"
        ]
    )

    static let characters = Theme(
        name: "Characters",
        image: "characters",
        words: [
            "Mickey", "Fiona", "Rapunzel", "Batman", "Superman",
            "Harry Potter", "Elsa", "Shrek", "Iron Man", "Hulk",
            "Wonder Woman", "Sherlock Holmes", "Spiderman", "Joker", "Darth Vader",
            "Mario", "Luigi", "Naruto", "SpongeBob", "Simba"
        ]
    )
    
    static let hobbies = Theme(
        name: "Hobbies",
        image: "hobbies",
        words: [
            "Dance", "Video Game", "Gym", "Paint", "Cooking",
            "Reading", "Swimming", "Running", "Cycling", "Photography",
            "Fishing", "Traveling", "Writing", "Singing", "Drawing",
            "Hiking", "Surfing", "Coding", "Gardening", "Skating"
        ]
    )
    
    static let animals = Theme(
        name: "Animals",
        image: "animals",
        words: [
            "Gorilla", "Dog", "Bird", "Lion", "Tiger",
            "Elephant", "Shark", "Dolphin", "Horse", "Cat",
            "Wolf", "Fox", "Bear", "Penguin", "Eagle",
            "Rabbit", "Snake", "Kangaroo", "Panda", "Zebra"
        ]
    )

    static let random = Theme(
        name: "Random",
        image: "random",
        words: [places, characters, hobbies, animals]
            .flatMap { $0.words }
            .shuffled()
    )

    static let all: [Theme] = [
        .places,
        .characters,
        .hobbies,
        .animals,
        .random
    ]
}
