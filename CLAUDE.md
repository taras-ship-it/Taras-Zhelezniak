# CLAUDE.md — MedSpa iOS App

This file provides context and conventions for AI assistants (Claude and others) working on this repository.

## Project Overview

**MedSpa** is a SwiftUI iOS application for a medical spa salon. It allows customers to browse services, book appointments online, and explore a photo gallery.

### Key Features
- **Services screen** — categorised list of spa/medical treatments
- **Online booking** — appointment scheduling with date/time picker and service selection
- **Photo gallery** — grid-based gallery showcasing salon work and facilities

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Swift 5.9+ |
| UI Framework | SwiftUI |
| Architecture | MVVM (Model–View–ViewModel) |
| Min iOS | 17.0 |
| Package manager | Swift Package Manager (SPM) |

## Repository Structure

```
MedSpaApp/
├── MedSpaApp.swift            # @main App entry point
├── ContentView.swift          # Root TabView
├── Models/
│   ├── Service.swift          # Service data model + sample data
│   ├── Appointment.swift      # Booking/appointment model
│   └── GalleryItem.swift      # Gallery photo model
├── ViewModels/
│   ├── ServicesViewModel.swift
│   ├── BookingViewModel.swift
│   └── GalleryViewModel.swift
└── Views/
    ├── HomeView.swift          # Welcome / home screen
    ├── ServicesView.swift      # Services list
    ├── ServiceDetailView.swift # Individual service detail
    ├── BookingView.swift       # Booking form
    ├── BookingConfirmView.swift# Booking confirmation
    └── GalleryView.swift       # Photo gallery grid
```

## Architecture — MVVM

- **Models** hold plain data structs (Identifiable, Codable).
- **ViewModels** are `@Observable` classes (iOS 17 Observation framework) that own business logic and state.
- **Views** are stateless SwiftUI views that read from ViewModels via `@Environment` or direct injection.
- Avoid putting business logic inside `View` bodies.

## Coding Conventions

### Swift / SwiftUI
- Use `@Observable` (not `ObservableObject`) for ViewModels on iOS 17+.
- Prefer `let` over `var`; use value types (structs) for models.
- Name views with the `View` suffix: `ServicesView`, `BookingView`.
- Name ViewModels with the `ViewModel` suffix: `ServicesViewModel`.
- Use `#Preview` macro for SwiftUI previews.
- Keep view files focused — extract sub-views when a view body exceeds ~50 lines.
- Use `AsyncImage` for remote images; use SF Symbols for icons.

### Naming
- Types: `UpperCamelCase`
- Properties / functions: `lowerCamelCase`
- Constants: `lowerCamelCase` (Swift style, not `ALL_CAPS`)
- Files match their primary type name exactly.

### Formatting
- 4-space indentation.
- Opening brace on the same line (`K&R` style for Swift).
- Maximum ~120 characters per line.

## Development Workflow

### Running the App
Open `MedSpaApp.xcodeproj` (or the SPM package root) in Xcode 15+, select an iOS 17 simulator, and press **Run (⌘R)**.

### Adding a New Service Category
1. Add a case to `Service.Category` enum in `Models/Service.swift`.
2. Add sample items to `Service.samples` array.
3. The `ServicesView` filter bar will pick it up automatically.

### Adding a New Screen
1. Create `Views/MyNewView.swift` with a `#Preview`.
2. Create `ViewModels/MyNewViewModel.swift` if the screen has state.
3. Add a `TabItem` or `NavigationLink` destination in `ContentView.swift` or the relevant parent view.

### Booking Flow
1. User selects a service in `ServicesView` → `ServiceDetailView`.
2. Taps "Book" → pushed to `BookingView` (pre-filled with service).
3. `BookingViewModel.submit()` validates and stores the appointment.
4. On success, `BookingConfirmView` is presented modally.

## Key Conventions for AI Assistants

- **Always use SwiftUI** — do not introduce UIKit unless wrapping a component that has no SwiftUI equivalent.
- **Target iOS 17+** — use `@Observable`, `NavigationStack`, `ContentUnavailableView`, and other modern APIs freely.
- **No third-party dependencies** unless explicitly requested; rely on Apple frameworks (Foundation, Combine, SwiftData if persistence is needed).
- **Sample data lives in the model files** (`static var samples: [Service]`) — keep it realistic for a med spa context.
- **Localization**: string literals in Views should use `LocalizedStringKey` or `String(localized:)` for future l10n readiness; Ukrainian and English are the primary languages.
- **Accessibility**: set `.accessibilityLabel` on interactive and image elements.
- **No force-unwraps** (`!`) in production code; use `guard let` / `if let`.
- When adding images: use `AsyncImage` for remote URLs or `Image(systemName:)` for SF Symbols — do not bundle large assets without approval.

## Environment & Configuration

Currently the app uses only in-memory sample data. When a real backend is introduced:
- Store base URL in `Info.plist` under `API_BASE_URL`.
- Use a `NetworkService` (to be created) for all HTTP calls.
- Keep secrets out of source control — use Xcode build configurations or `.xcconfig` files.

## Testing

- Unit tests target: `MedSpaAppTests` — test ViewModels and model logic.
- UI tests target: `MedSpaAppUITests` — test critical flows (booking submission, tab navigation).
- Run all tests: **⌘U** in Xcode or `xcodebuild test -scheme MedSpaApp -destination 'platform=iOS Simulator,name=iPhone 16'`.

## Commit Style

Use conventional commits:
```
feat: add photo gallery grid view
fix: correct date validation in BookingViewModel
refactor: extract ServiceCardView from ServicesView
docs: update CLAUDE.md with testing instructions
```
