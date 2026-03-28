import Foundation

func getCharacters() -> [GameCharacter] {
    [
        GameCharacter(
            name: "Aeris Flameborn",
            portraitSymbol: "flame.fill",
            characterClass: .mage,
            level: 18,
            health: 76,
            magic: 95,
            attack: 42,
            defense: 30,
            speed: 58,
            element: .fire,
            isBoss: false,
            biography: "A battle mage who specializes in explosive fire spells and ranged burst damage."
        ),
        GameCharacter(
            name: "Darius Ironwall",
            portraitSymbol: "shield.fill",
            characterClass: .warrior,
            level: 24,
            health: 120,
            magic: 12,
            attack: 68,
            defense: 88,
            speed: 32,
            element: .earth,
            isBoss: false,
            biography: "A frontline tank with high defense and enough attack power to punish reckless enemies."
        ),
        GameCharacter(
            name: "Nyx Voidfang",
            portraitSymbol: "moon.stars.fill",
            characterClass: .rogue,
            level: 30,
            health: 140,
            magic: 75,
            attack: 92,
            defense: 60,
            speed: 96,
            element: .dark,
            isBoss: true,
            biography: "A late-game boss known for shadow attacks, teleportation, and extremely high speed."
        )
    ]
}
