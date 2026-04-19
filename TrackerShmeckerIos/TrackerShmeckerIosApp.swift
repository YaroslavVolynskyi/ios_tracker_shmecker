import SwiftUI
import SwiftData

@main
struct TrackerShmeckerIosApp: App {
    let modelContainer: ModelContainer

    init() {
        do {
            modelContainer = try ModelContainer(for: DayEntryEntity.self)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            AppNavigation()
                .onAppear {
                    seedIfNeeded()
                }
        }
        .modelContainer(modelContainer)
    }

    @MainActor
    private func seedIfNeeded() {
        let context = modelContainer.mainContext
        if SampleData.needsSeeding(context: context) {
            SampleData.seed(context: context)
        }
    }
}
