import SwiftUI

struct CharacterDetailView: View {
    @Binding var character: GameCharacter
    @State private var showEditCharacter = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                HStack(spacing: 16) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(character.isBoss ? Color.red.opacity(0.18) : Color.blue.opacity(0.14))
                            .frame(width: 110, height: 110)
                        
                        Image(systemName: character.portraitSymbol)
                            .font(.system(size: 48))
                            .foregroundStyle(character.isBoss ? .red : .blue)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text(character.name)
                            .font(.title2.weight(.bold))
                        Text("\(character.characterClass.rawValue) • \(character.element.rawValue)")
                            .foregroundStyle(.secondary)
                        Text("Level \(character.level)")
                            .foregroundStyle(.secondary)
                        if character.isBoss {
                            Label("Boss Character", systemImage: "crown.fill")
                                .foregroundStyle(.red)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Stats")
                        .font(.title3.weight(.semibold))
                    StatRow(label: "Health", value: character.health, color: .green)
                    StatRow(label: "Magic", value: character.magic, color: .purple)
                    StatRow(label: "Attack", value: character.attack, color: .orange)
                    StatRow(label: "Defense", value: character.defense, color: .blue)
                    StatRow(label: "Speed", value: character.speed, color: .pink)
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Biography")
                        .font(.title3.weight(.semibold))
                    Text(character.biography.isEmpty ? "No biography added yet." : character.biography)
                        .foregroundStyle(character.biography.isEmpty ? .secondary : .primary)
                }
            }
            .padding()
        }
        .navigationTitle("Character Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Edit") {
                    showEditCharacter = true
                }
            }
        }
        .sheet(isPresented: $showEditCharacter) {
            AddEditCharacterView(character: $character)
        }
    }
}

private struct StatRow: View {
    let label: String
    let value: Int
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(label)
                Spacer()
                Text("\(value)")
                    .fontWeight(.semibold)
            }
            
            ProgressView(value: Double(value), total: 100)
                .tint(color)
        }
    }
}
