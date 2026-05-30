# Palestine Culture & Food

A native iOS app that celebrates Palestinian heritage by showcasing traditional foods and iconic olive varieties. Built with SwiftUI, the app lets users explore rich cultural stories, ingredients, history, and significance behind each item.

---

## Screenshots

> *Add screenshots here once you build the app on your device.*

---

## Features

- **Traditional Foods** — Explore dishes like Musakhan and Maqluba with full descriptions, ingredients, history, and cultural context
- **Famous Olives** — Discover Palestinian olive varieties (Nabali, Souri) with growing regions and characteristics
- **Offline-first** — All content is bundled locally, no internet connection required
- **Clean SwiftUI architecture** — Easy to extend with new categories or items

---

## Requirements

| Tool | Minimum Version |
|------|----------------|
| Xcode | 16.0+ |
| iOS Deployment Target | 17.0+ |
| Swift | 5.10+ |
| macOS (for development) | 14 (Sonoma)+ |

---

## Getting Started

### 1. Clone the repository

```bash
git clone git@github.com:Mendezoov/PalestineCultureFood.git
cd PalestineCultureFood
```

### 2. Open in Xcode

```bash
open SimpleCapstone.xcodeproj
```

### 3. Run the app

Select a simulator or your connected iPhone in the Xcode toolbar, then press **⌘R**.

> No API keys, no CocoaPods, no Swift Package dependencies — just open and run.

---

## Project Structure

```
SimpleCapstone/
├── SimpleCapstone.xcodeproj        # Xcode project file
└── SimpleCapstone/
    ├── SimpleCapstoneApp.swift     # App entry point (@main)
    ├── Models/
    │   ├── PalestinianData.swift   # Top-level Codable wrapper
    │   ├── Food.swift              # Food data model
    │   ├── Olive.swift             # Olive data model
    │   ├── PalestinianItem.swift   # Shared item model
    │   └── DataManager.swift       # Loads & publishes JSON data
    ├── Views/
    │   ├── ContentView.swift       # Home screen with category cards
    │   ├── FoodCategoryView.swift  # List of all foods
    │   ├── FoodDetailView.swift    # Full detail page for a food item
    │   ├── OliveCategoryView.swift # List of all olives
    │   └── OliveDetailView.swift   # Full detail page for an olive
    ├── data/
    │   └── palestinian_items.json  # All content (foods + olives)
    └── Assets.xcassets             # Images and app icon
```

---

## Adding New Content

The app is data-driven. To add a new food item or olive variety, open `SimpleCapstone/data/palestinian_items.json` and append a new entry following the existing structure:

**Food entry shape:**
```json
{
  "id": "unique-id",
  "name": "Display Name",
  "summary": "One-sentence summary shown in the list",
  "description": "Full paragraph description",
  "ingredients": ["Ingredient 1", "Ingredient 2"],
  "history": "Historical background",
  "culturalSignificance": "Cultural meaning and importance"
}
```

**Olive entry shape:**
```json
{
  "id": "unique-id",
  "name": "Display Name",
  "summary": "One-sentence summary shown in the list",
  "description": "Full paragraph description",
  "characteristics": ["Trait 1", "Trait 2"],
  "growingRegions": ["Region 1", "Region 2"],
  "history": "Historical background",
  "culturalSignificance": "Cultural meaning and importance"
}
```

To show an image in the detail view, add an asset to `Assets.xcassets` with the same name as the item's `id`.

---

## Architecture

- **No third-party dependencies** — pure Swift + SwiftUI
- **DataManager** — `ObservableObject` that decodes the bundled JSON once on launch and publishes typed arrays to all views
- **Navigation** — `NavigationView` with `NavigationLink` (compatible with iOS 16+)
- **Models** — All `Codable` and `Identifiable` for seamless JSON decoding and `ForEach` rendering

---

## Contributing

Pull requests are welcome! If you want to:

- Add more Palestinian dishes or olive varieties
- Improve the UI or accessibility
- Add localization (Arabic support)
- Add search or filtering

Please open an issue first to discuss the change.

---

## License

This project is open source and available under the [MIT License](LICENSE).

---

## Author

**Mendezoov** — [github.com/Mendezoov](https://github.com/Mendezoov)
