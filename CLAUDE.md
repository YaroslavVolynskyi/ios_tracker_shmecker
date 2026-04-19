# TrackerShmeckerIos

iOS port of the [TrackerShmecker](https://github.com/YaroslavVolynskyi/TrackerShmecker) Android fitness activity tracker app.

## Project Overview

A personal fitness activity tracker that lets the user log daily workouts (Gym, Tennis, Pool) or rest days, view them on a calendar, and see yearly/monthly statistics. The iOS version should be a faithful port of the Android app's features and UX, adapted to iOS conventions.

### Core Features (ported from Android)

1. **Main Calendar Screen** -- vertically scrollable calendar (Jan 2024 to present) with color-coded day cells by activity type
2. **Activity Logging** -- tap to set today's activity; long-press to toggle multiple activities per day
3. **Day Notes** -- tap a day cell to open an overlay card for adding/editing text notes (e.g., "78.5kg, 6.5% fat")
4. **Streak Display** -- current consecutive workout streak + "X out of last 10 days active" count
5. **Year Totals Screen** -- hero workout count with YoY delta, per-activity breakdowns, mini-month heatmap grid (GitHub-contributions style), active days percentage
6. **Navigation** -- main calendar screen and year totals screen; tapping a mini-month scrolls calendar to that month
7. **Push Notifications** -- reminder notifications (Firebase FCM on Android; use APNs on iOS)

### Activity Types

| Type     | Color Theme | Description    |
|----------|-------------|----------------|
| GYM      | Purple      | Weight training |
| TENNIS   | Green       | Tennis          |
| POOL     | Blue        | Swimming        |
| DAY_OFF  | Muted brown | Rest day        |

Days support multiple activity types simultaneously (e.g., gym + tennis on the same day).

## Tech Stack

| Layer           | Technology                     |
|-----------------|--------------------------------|
| UI Framework    | SwiftUI (iOS 17+)              |
| Architecture    | MVVM with Unidirectional Data Flow |
| Data Binding    | `@Observable` macro (Observation framework) |
| Persistence     | SwiftData                      |
| Dependency Injection | Swift Environment + constructor injection |
| Concurrency     | Swift Concurrency (async/await, @MainActor) |
| Navigation      | NavigationStack                |
| Notifications   | APNs (UserNotifications framework) |
| Min Deployment  | iOS 17.0                       |
| Language         | Swift 6 (strict concurrency)  |

## Architecture

### MVVM + Unidirectional Data Flow

```
View (SwiftUI) --> ViewModel (@Observable, @MainActor) --> Repository (protocol) --> SwiftData
```

- **Views**: Declarative SwiftUI structs. Observe ViewModel properties directly (no `@Published` needed with `@Observable`). Views are small, composable, and stateless beyond `@State` for local UI state.
- **ViewModels**: Annotated with `@Observable` and `@MainActor`. Hold UI state, handle user actions, delegate data operations to the repository. One ViewModel per screen.
- **Repository**: Protocol-based data access layer (`FitnessRepository` protocol with `SwiftDataFitnessRepository` implementation). Abstracts persistence from ViewModels.
- **Models**: Swift value types for domain models; `@Model` classes for SwiftData entities.

### Data Models

**Domain model:**
```swift
struct DayEntry {
    let date: Date
    var activityTypes: [ActivityType]
    var note: String?
}
```

**Persistence model (SwiftData):**
```swift
@Model
class DayEntryEntity {
    #Unique([\.date])
    var date: Date          // calendar day (time stripped)
    var activityTypes: String?  // comma-separated ActivityType raw values
    var note: String?
}
```

**ActivityType:**
```swift
enum ActivityType: String, Codable, CaseIterable {
    case gym, tennis, pool, dayOff

    var label: String { ... }
    var emoji: String { ... }
    var cellColor: Color { ... }
    var buttonColor: Color { ... }
    var dotColor: Color { ... }
}
```

### State Models

```swift
// Main screen
struct MainUiState {
    var months: [Date]              // first day of each month
    var entries: [Date: DayEntry]   // keyed by calendar day
    var selectedDate: Date?
    var today: Date
    var streakCount: Int
    var lastTenActiveCount: Int
    var yearTotals: [ActivityType: Int]
}

// Year totals screen
struct YearTotalsUiState {
    var year: Int
    var totalWorkouts: Int
    var previousYearWorkouts: Int
    var activityCounts: [ActivityType: Int]
    var monthSummaries: [MonthSummary]
    var activeDaysPercent: Double
}
```

## Project Structure

```
TrackerShmeckerIos/
  TrackerShmeckerIos/
    App/
      TrackerShmeckerIosApp.swift      # @main entry, ModelContainer setup
    Models/
      ActivityType.swift               # enum with display properties
      DayEntry.swift                   # domain model
      DayEntryEntity.swift             # SwiftData @Model
      MonthSummary.swift               # month stats model
    Data/
      FitnessRepository.swift          # protocol
      SwiftDataFitnessRepository.swift # SwiftData implementation
      SampleData.swift                 # seed data for development
    ViewModels/
      MainViewModel.swift              # calendar screen logic
      YearTotalsViewModel.swift        # year stats logic
    Views/
      Main/
        MainScreen.swift               # calendar screen
        Components/
          CalendarHeader.swift
          WeekdayRow.swift
          MonthBlock.swift
          DayCell.swift
          DayNoteCard.swift
          ActivityButtonBar.swift
          StreakLine.swift
      YearTotals/
        YearTotalsScreen.swift         # year summary screen
        Components/
          MiniMonthCard.swift
          ActivityPill.swift
    Navigation/
      AppNavigation.swift              # NavigationStack + routes
    Extensions/
      Date+Extensions.swift            # date helpers
      Color+Extensions.swift           # activity color definitions
    Resources/
      Assets.xcassets/
  TrackerShmeckerIosTests/
  TrackerShmeckerIosUITests/
```

## Coding Conventions

### Swift Style
- Follow [Swift API Design Guidelines](https://www.swift.org/documentation/api-design-guidelines/)
- Use `struct` over `class` unless reference semantics are needed (except SwiftData `@Model` which requires `class`)
- Prefer `let` over `var`; use `guard` for early exits
- Use trailing closure syntax for the last closure parameter only
- Access control: default to `private`, use `internal` explicitly where appropriate
- One primary type per file

### SwiftUI Patterns
- Use `@Observable` macro (NOT `ObservableObject`/`@Published`)
- Use `@State` for view-local state only
- Use `@Environment` for shared dependencies (ModelContext, custom environment keys)
- Use `@Bindable` for two-way bindings to `@Observable` models
- Keep views small and composable; extract subviews into separate structs
- Use SwiftUI previews for all views

### Concurrency
- Annotate ViewModels with `@MainActor`
- Use `async/await` for all asynchronous operations
- Use `Task { }` for launching async work from synchronous contexts (e.g., `.task` modifier, button actions)
- Target Swift 6 strict concurrency compliance

### Data Layer
- Repository pattern: always access data through the `FitnessRepository` protocol
- SwiftData `ModelContext` lives in the repository, injected via environment
- Use `@Query` in views only for simple, read-only lists; complex queries go through the repository
- Map between `DayEntryEntity` (persistence) and `DayEntry` (domain) at the repository boundary

### Navigation
- Use `NavigationStack` with typed navigation paths
- Define routes as an enum
- Pass minimal data through navigation; let destination ViewModels load their own data

### Testing
- Use Swift Testing framework (`@Test`, `@Suite`, `#expect`) for unit tests
- Test ViewModels and Repository logic
- Use protocol-based mocks for repository in ViewModel tests
- Use SwiftUI previews as visual verification during development

## Key Differences from Android Version

| Android                  | iOS                                    |
|--------------------------|----------------------------------------|
| Jetpack Compose          | SwiftUI                                |
| Hilt DI                  | Swift Environment + constructor injection |
| Room database            | SwiftData                              |
| `StateFlow<UiState>`     | `@Observable` properties               |
| Navigation Compose       | NavigationStack                        |
| Firebase Cloud Messaging | APNs (UserNotifications)               |
| Material 3               | Native iOS design language             |
| `LocalDate`              | `Date` with Calendar helpers           |

## Build & Run

- Open `TrackerShmeckerIos.xcodeproj` in Xcode 16+
- Set deployment target: iOS 17.0
- Select a simulator or device and run
- No external dependencies (SPM packages) required for the initial setup

## Design Notes

- Match the Android app's UX as closely as possible while respecting iOS platform conventions
- Use native iOS colors and typography (no Material 3 porting)
- Calendar starts from January 2024 (consistent with Android version)
- Today defaults to DAY_OFF if no entry exists
- The app is a personal project -- keep the architecture clean but avoid over-engineering
