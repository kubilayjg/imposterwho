---
name: Imposter Who Flutter App
overview: Create a Flutter party game app where players try to identify the imposter who doesn't know the secret word. The app will use clean architecture, feature-based structure, and support both Turkish and English languages.
todos:
  - id: project-setup
    content: Create Flutter project with dependencies (riverpod, go_router, shared_preferences, google_fonts, flutter_animate)
    status: in_progress
  - id: theme-system
    content: Build theme system with AppColors, AppTheme, AppTextStyles for easy UI customization
    status: pending
  - id: i18n-setup
    content: Configure internationalization with Turkish and English ARB files
    status: pending
  - id: data-models
    content: Create data models (GameSettings, Player, Category, GameState) and word repository
    status: pending
  - id: word-data
    content: Create JSON word lists for all categories in both languages
    status: pending
  - id: shared-widgets
    content: Build reusable widgets (cards, buttons, dialogs, chips, toggles)
    status: pending
  - id: home-screen
    content: Implement home screen with game mode, players, categories, and settings sections
    status: pending
  - id: player-dialogs
    content: Create player edit dialog and category selection dialog
    status: pending
  - id: game-provider
    content: Implement game state management with Riverpod (setup, role assignment, phase transitions)
    status: pending
  - id: player-card-screen
    content: Build player card screen with hold-to-reveal gesture and role display
    status: pending
  - id: discussion-screen
    content: Create discussion screen with conversation starter and reveal button
    status: pending
  - id: reveal-screen
    content: Implement game result screen showing imposter and word
    status: pending
  - id: navigation
    content: Set up go_router navigation with proper game flow routing
    status: pending
  - id: polish
    content: Add animations, transitions, and handle edge cases
    status: pending
isProject: false
---

# Imposter Who - Flutter App Implementation Plan

## Architecture Overview

```mermaid
graph TB
    subgraph presentation [Presentation Layer]
        UI[Screens/Widgets]
        Providers[Riverpod Providers]
    end
    
    subgraph domain [Domain Layer]
        Models[Game Models]
        Services[Game Logic Services]
    end
    
    subgraph data [Data Layer]
        LocalStorage[SharedPreferences]
        WordRepo[Word Repository]
        FutureFirebase[Firebase - Future]
    end
    
    UI --> Providers
    Providers --> Services
    Services --> Models
    Services --> WordRepo
    Services --> LocalStorage
```



## Project Structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/                 # Theming system for easy UI changes
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   └── app_text_styles.dart
│   ├── constants/
│   ├── utils/
│   └── extensions/
├── l10n/                      # Internationalization
│   ├── app_en.arb
│   └── app_tr.arb
├── features/
│   ├── home/                  # Main setup screen
│   ├── game/                  # Game flow screens
│   ├── settings/              # App settings
│   └── premium/               # Mock premium features
├── shared/
│   ├── widgets/               # Reusable UI components
│   ├── models/                # Game data models
│   ├── providers/             # Global state providers
│   └── services/              # Game logic services
└── data/
    ├── repositories/
    └── datasources/
        └── words/             # Word lists by category (JSON)
```

## Key Dependencies

- **flutter_riverpod**: State management (clean, testable)
- **go_router**: Navigation with deep linking support
- **flutter_localizations**: i18n support
- **shared_preferences**: Local storage for settings
- **google_fonts**: Typography (easily changeable)
- **flutter_animate**: Smooth animations

## Feature Breakdown

### 1. Core Theme System (Easy UI Changes)

Create a centralized design system:

- `AppColors` - All colors defined in one place
- `AppTheme` - Material theme configuration
- `AppTextStyles` - Typography system
- Semantic color naming (e.g., `playerCardYellow`, `imposterCardCyan`)

### 2. Home Screen Features

- Game mode toggle (Classic/Online - Online disabled for now)
- Players chip list with edit dialog (3-20 players)
- Categories selection with multi-select
- Premium lock icons on certain categories
- Imposter count selector based on player count
- Time limit toggle
- Imposter hint toggle
- Start game button with validation

### 3. Game Flow

```mermaid
stateDiagram_v2
    [*] --> Setup: Start Game
    Setup --> PlayerTurn: Begin
    PlayerTurn --> PlayerTurn: Next Player
    PlayerTurn --> Discussion: All Players Viewed
    Discussion --> Reveal: Show Results
    Reveal --> [*]: New Game
```



**Player Card Screen:**

- Different background colors per player (cycling palette)
- Hold-to-reveal gesture for word display
- Imposter gets special red "SEN IMPOSTERSIN!" card
- "Next Player" button

**Discussion Screen:**

- Shows randomly selected conversation starter
- Camera button (disabled/hidden for now)
- "Reveal Imposter" button with confirmation dialog

**Reveal Screen:**

- Display imposter name(s)
- Display the secret word
- "New Game" button

### 4. Data Models

```dart
class GameSettings {
  final GameMode mode;
  final List<Player> players;
  final List<Category> selectedCategories;
  final int imposterCount;
  final bool timeLimitEnabled;
  final Duration? timeLimit;
  final bool imposterHintEnabled;
}

class Player {
  final String id;
  final String name;
  final PlayerRole? role; // assigned during game
}

class Category {
  final String id;
  final String nameKey; // i18n key
  final String emoji;
  final bool isPremium;
  final List<String> words;
}

class GameState {
  final List<Player> players;
  final String secretWord;
  final List<String> imposterIds;
  final int currentPlayerIndex;
  final GamePhase phase;
}
```

### 5. Word Categories Data

Store word lists as JSON assets:

- `assets/words/tr/daily_items.json`
- `assets/words/tr/famous_people.json`
- `assets/words/en/daily_items.json`
- etc.

**Categories from screenshots:**

- Gunluk Esyalar (Daily Items) - Free
- Unlu Insanlar (Famous People) - Free
- Yiyecek ve Icecekler (Food & Drinks) - Free
- Hayvanlar (Animals) - Premium
- Markalar ve Logolar (Brands & Logos) - Premium
- Renkler ve Sekiller (Colors & Shapes) - Premium
- Ulkeler ve Sehirler (Countries & Cities) - Premium

### 6. Internationalization Setup

Using Flutter's built-in localization with ARB files:

- `app_en.arb` - English strings
- `app_tr.arb` - Turkish strings
- Auto-generated `AppLocalizations` class

### 7. Future Firebase Online Mode (Architecture Prep)

Prepare abstractions for future implementation:

- `GameRepository` interface with `LocalGameRepository` implementation
- Room/lobby data model ready
- Share link generation utility (placeholder)

## Implementation Order

1. **Project setup** - Create Flutter project, dependencies, folder structure
2. **Theme system** - Colors, typography, reusable widgets
3. **i18n setup** - Localization configuration and initial strings
4. **Data layer** - Models, word repository, local storage
5. **Home screen** - Full configuration UI with all dialogs
6. **Game flow** - Player cards, discussion, reveal screens
7. **Polish** - Animations, transitions, edge cases

