import Foundation

struct DayEntry: Identifiable, Equatable {
    let date: Date
    var activityTypes: [ActivityType]
    var note: String?

    var id: Date { date }

    var hasNote: Bool {
        guard let note else { return false }
        return !note.isEmpty
    }

    var isEmpty: Bool {
        activityTypes.isEmpty
    }

    var primaryActivity: ActivityType? {
        activityTypes.first
    }
}
