# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

AlarmCalendar is an iOS application built with SwiftUI, created with Xcode 26.2. The project targets iOS 26.2+ and uses Swift 5.0 with modern concurrency features enabled.

**Bundle Identifier**: `com.ito.taiga.AlarmCalendar`
**Development Team**: 2KUQ5AS45S

## Build and Test Commands

### Building the Project
```bash
# Build the app (requires Xcode and iOS Simulator or device)
xcodebuild -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -configuration Debug build

# Build for release
xcodebuild -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -configuration Release build
```

### Running Tests
```bash
# Run unit tests
xcodebuild test -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -destination 'platform=iOS Simulator,name=iPhone 16 Pro'

# Run only AlarmCalendarTests
xcodebuild test -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -destination 'platform=iOS Simulator,name=iPhone 16 Pro' -only-testing:AlarmCalendarTests

# Run UI tests
xcodebuild test -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -destination 'platform=iOS Simulator,name=iPhone 16 Pro' -only-testing:AlarmCalendarUITests

# Run a specific test
xcodebuild test -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -destination 'platform=iOS Simulator,name=iPhone 16 Pro' -only-testing:AlarmCalendarTests/AlarmCalendarTests/example
```

### Development Workflow
```bash
# Open the project in Xcode
open AlarmCalendar.xcodeproj

# Clean build folder
xcodebuild clean -project AlarmCalendar.xcodeproj -scheme AlarmCalendar
```

## Architecture

### Project Structure
```
AlarmCalendar/
├── AlarmCalendar/              # Main app target
│   ├── AlarmCalendarApp.swift  # App entry point (@main) with SwiftData container
│   ├── ContentView.swift       # Root view displaying MonthCalendarView
│   ├── Models/                 # SwiftData models
│   │   ├── CalendarEvent.swift         # Event data model
│   │   ├── RecurrenceRule.swift        # Recurrence types and instances
│   │   └── EventCategory.swift         # Event categories
│   ├── ViewModels/             # MVVM ViewModels
│   │   ├── CalendarViewModel.swift     # Calendar logic and state
│   │   └── EventFormViewModel.swift    # Event form data and validation
│   ├── Views/                  # SwiftUI views
│   │   ├── Calendar/                   # Calendar display components
│   │   │   ├── MonthCalendarView.swift
│   │   │   ├── CalendarGridView.swift
│   │   │   ├── CalendarDayCell.swift
│   │   │   └── CalendarHeaderView.swift
│   │   ├── EventList/                  # Event display components
│   │   │   └── EventRowView.swift
│   │   └── EventForm/                  # Event creation/editing
│   │       ├── EventFormView.swift
│   │       ├── CategoryPickerView.swift
│   │       └── RecurrencePickerView.swift
│   ├── Utilities/              # Helper extensions and utilities
│   │   ├── DateExtensions.swift        # Date manipulation helpers
│   │   ├── ColorExtensions.swift       # Hex color conversion
│   │   ├── RecurrenceCalculator.swift  # Recurrence instance generation
│   │   └── KeyboardDismiss.swift       # Keyboard dismiss utilities
│   └── Assets.xcassets/        # App icons, accent colors, images
├── AlarmCalendarTests/         # Unit tests (uses Swift Testing framework)
└── AlarmCalendarUITests/       # UI tests (uses XCTest)
```

### Key Technologies
- **SwiftUI**: UI framework for all views
- **Swift Testing**: Modern testing framework for unit tests (using `@Test` macro)
- **XCTest**: Framework for UI tests
- **Swift Concurrency**: Uses modern async/await with strict concurrency checking enabled

### Build Configuration Notes
- **Swift Settings**:
  - `SWIFT_APPROACHABLE_CONCURRENCY = YES`
  - `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor` - All types default to MainActor isolation
  - `SWIFT_UPCOMING_FEATURE_MEMBER_IMPORT_VISIBILITY = YES`
- **Supported Devices**: iPhone and iPad (TARGETED_DEVICE_FAMILY = "1,2")
- **Preview Support**: SwiftUI previews are enabled (`ENABLE_PREVIEWS = YES`)
- **String Catalogs**: Automatic generation enabled for localization

### Testing Framework
- **Unit Tests**: Use Swift Testing framework (`import Testing`) with `@Test` attribute
- **UI Tests**: Use XCTest framework with `XCTestCase` subclasses
- Unit tests can import the main module with `@testable import AlarmCalendar`

## Application Features

### Implemented Features
1. **Calendar Display**: Month view calendar with event indicators and swipe navigation
2. **Event Management**: Create, edit, and delete events
3. **Selected Day Events**: View events for the selected day below the calendar
4. **Event Properties**:
   - Title and date/time (start and end)
   - Notes/description
   - Category with color coding (仕事, 個人, 家族, 趣味, その他)
   - Recurrence settings (daily, weekly, monthly, yearly)
5. **Recurrence System**: Dynamic generation of recurring event instances
6. **Swipe Navigation**: Swipe left/right to navigate between months
7. **Keyboard Management**: Tap outside text fields or scroll to dismiss keyboard

### Key Design Patterns
- **MVVM Architecture**: ViewModels separate business logic from UI
- **SwiftData**: Native iOS data persistence with `@Model` macro
- **Efficient Recurrence**: Store one event in database, generate instances dynamically for display
- **Modular Components**: Reusable UI components (CalendarDayCell, EventRowView, etc.)

### Data Model
- **CalendarEvent**: SwiftData model with recurrence rules
- **RecurrenceInstance**: Computed instances for display (not stored)
- **EventCategory**: Predefined categories (仕事, 個人, 家族, 趣味, その他)
