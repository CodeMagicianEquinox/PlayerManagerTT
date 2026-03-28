import SwiftUI

struct PlayerContentView: View {
    @State private var characters = getCharacters()
    @State private var showAddCharacter = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach($characters) { $character in
                    NavigationLink(destination: CharacterDetailView(character: $character)) {
                        CharacterListItem(character: character)
                    }
                }
            }
            .navigationTitle("PlayerManagerTT")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddCharacter = true
                    } label: {
                        Label("Add Character", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddCharacter) {
                AddEditCharacterView(newCharacter: .empty) { savedCharacter in
                    characters.append(savedCharacter)
                }
            }
        }
    }
}

#Preview {
    PlayerContentView()
}
