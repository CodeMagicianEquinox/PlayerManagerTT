import SwiftUI

struct CharacterListItem: View {
    let character: GameCharacter
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(character.isBoss ? Color.red.opacity(0.18) : Color.blue.opacity(0.14))
                    .frame(width: 64, height: 64)
                
                Image(systemName: character.portraitSymbol)
                    .font(.system(size: 28))
                    .foregroundStyle(character.isBoss ? .red : .blue)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(character.name)
                    .font(.headline)
                Text("\(character.characterClass.rawValue) • Lv. \(character.level)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text("HP \(character.health)  ATK \(character.attack)  MAG \(character.magic)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            if character.isBoss {
                Text("Boss")
                    .font(.caption.weight(.semibold))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.red.opacity(0.14))
                    .clipShape(Capsule())
            }
        }
        .padding(.vertical, 4)
    }
}
