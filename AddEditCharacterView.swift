import SwiftUI

struct AddEditCharacterView: View {
    @Environment(\.dismiss) private var dismiss
    
    private let characterBinding: Binding<GameCharacter>?
    private let onSaveNewCharacter: ((GameCharacter) -> Void)?
    
    @State private var draftCharacter: GameCharacter
    
    init(character: Binding<GameCharacter>) {
        self.characterBinding = character
        self.onSaveNewCharacter = nil
        _draftCharacter = State(initialValue: character.wrappedValue)
    }
    
    init(newCharacter: GameCharacter = .empty, onSave: @escaping (GameCharacter) -> Void) {
        self.characterBinding = nil
        self.onSaveNewCharacter = onSave
        _draftCharacter = State(initialValue: newCharacter)
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section("Basic Info") {
                    TextField("Character name", text: $draftCharacter.name)
                    
                    Picker("Portrait", selection: $draftCharacter.portraitSymbol) {
                        Text("Sword").tag("figure.fencing")
                        Text("Shield").tag("shield.fill")
                        Text("Flame").tag("flame.fill")
                        Text("Sparkles").tag("sparkles")
                        Text("Moon").tag("moon.stars.fill")
                        Text("Cross").tag("cross.case.fill")
                    }
                    
                    Picker("Class", selection: $draftCharacter.characterClass) {
                        ForEach(CharacterClass.allCases) { characterClass in
                            Text(characterClass.rawValue).tag(characterClass)
                        }
                    }
                    
                    Picker("Element", selection: $draftCharacter.element) {
                        ForEach(ElementAffinity.allCases) { element in
                            Text(element.rawValue).tag(element)
                        }
                    }
                    
                    Stepper("Level: \(draftCharacter.level)", value: $draftCharacter.level, in: 1...99)
                    Toggle("Boss Character", isOn: $draftCharacter.isBoss)
                }
                
                Section("Stats") {
                    Stepper("Health: \(draftCharacter.health)", value: $draftCharacter.health, in: 0...200, step: 5)
                    Stepper("Magic: \(draftCharacter.magic)", value: $draftCharacter.magic, in: 0...200, step: 5)
                    Stepper("Attack: \(draftCharacter.attack)", value: $draftCharacter.attack, in: 0...100, step: 5)
                    Stepper("Defense: \(draftCharacter.defense)", value: $draftCharacter.defense, in: 0...100, step: 5)
                    Stepper("Speed: \(draftCharacter.speed)", value: $draftCharacter.speed, in: 0...100, step: 5)
                }
                
                Section("Biography") {
                    TextEditor(text: $draftCharacter.biography)
                        .frame(height: 150)
                }
            }
            .navigationTitle(draftCharacter.name.isEmpty ? "Add Character" : "Edit Character")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if let characterBinding {
                            characterBinding.wrappedValue = draftCharacter
                        } else {
                            onSaveNewCharacter?(draftCharacter)
                        }
                        dismiss()
                    }
                    .disabled(draftCharacter.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}
