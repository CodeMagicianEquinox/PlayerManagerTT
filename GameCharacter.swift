import Foundation

enum CharacterClass: String, CaseIterable, Identifiable {
    case warrior = "Warrior"
    case mage = "Mage"
    case rogue = "Rogue"
    case archer = "Archer"
    case healer = "Healer"
    
    var id: String { rawValue }
}

enum ElementAffinity: String, CaseIterable, Identifiable {
    case fire = "Fire"
    case water = "Water"
    case earth = "Earth"
    case wind = "Wind"
    case light = "Light"
    case dark = "Dark"
    
    var id: String { rawValue }
}

struct GameCharacter: Identifiable {
    var id = UUID()
    var name: String
    var portraitSymbol: String
    var characterClass: CharacterClass
    var level: Int
    var health: Int
    var magic: Int
    var attack: Int
    var defense: Int
    var speed: Int
    var element: ElementAffinity
    var isBoss: Bool
    var biography: String
    
    static let empty = GameCharacter(
        name: "",
        portraitSymbol: "person.crop.square",
        characterClass: .warrior,
        level: 1,
        health: 50,
        magic: 20,
        attack: 15,
        defense: 10,
        speed: 10,
        element: .fire,
        isBoss: false,
        biography: ""
    )
}
