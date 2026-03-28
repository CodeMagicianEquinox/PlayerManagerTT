# PlayerManagerTT

This folder contains a separate SwiftUI app scaffold for a video game character manager so the existing BookManager app can stay untouched.

Files included:

- `PlayerManagerTTApp.swift`
- `PlayerContentView.swift`
- `GameCharacter.swift`
- `CharacterData.swift`
- `CharacterListItem.swift`
- `CharacterDetailView.swift`
- `AddEditCharacterView.swift`

The app supports:

- a character model with stats like health, magic, attack, defense, and speed
- a list view with character summaries
- a detail view with full stats and biography
- an add/edit form using `TextField`, `TextEditor`, `Picker`, `Toggle`, and `Stepper`
- `@State`, `@Binding`, `NavigationView`, `NavigationLink`, and `sheet`

The Xcode project now lives at the root of this folder in `PlayerManagerTT.xcodeproj`, alongside the Swift source files it builds.
