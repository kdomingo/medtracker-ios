# MedTracker iOS

This is the Clean Architecture SwiftUI port of the Android MedTracker application. 

## Structure

- **Domain**: Contains the core business rules, entities (`Medication`, `IntakeEvent`, `IntakeReminder`), and interface protocols (`MedRepository`, `ReminderScheduler`).
- **Data**: (To be implemented) Will contain CoreData/SwiftData entities and the implementation of Repositories.
- **Presentation**: Contains SwiftUI Views (`Screens` and `Components`) and `ViewModels` using Combine (`MedListViewModel`, `EditMedicationViewModel`, `MedDetailsViewModel`).
- **Core**: Contains extensions, theme definitions, and general utilities.
- **App**: Contains the `App` entry point.

## Next Steps
1. Create a new Xcode project natively in this directory if you want to use `.xcodeproj`.
2. Drag the `MedTracker` directory into your Xcode project.
3. Implement the Data layer using `CoreData` or `SwiftData` to conform to `MedRepository`.
4. Setup a dependency injection framework (e.g., Factory, Swinject, or simply environment objects) inside `MedTrackerApp.swift`.
