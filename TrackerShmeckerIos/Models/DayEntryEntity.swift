import Foundation
import SwiftData

@Model
final class DayEntryEntity {
    #Unique<DayEntryEntity>([\.date])

    var date: Date
    var activityTypes: String?
    var note: String?

    init(date: Date, activityTypes: String? = nil, note: String? = nil) {
        self.date = date.startOfDay
        self.activityTypes = activityTypes
        self.note = note
    }

    func toDayEntry() -> DayEntry {
        let types: [ActivityType] = parseActivityTypes()
        return DayEntry(date: date.startOfDay, activityTypes: types, note: note)
    }

    static func from(_ entry: DayEntry) -> DayEntryEntity {
        let typesString = entry.activityTypes.map(\.rawValue).joined(separator: ",")
        return DayEntryEntity(
            date: entry.date.startOfDay,
            activityTypes: typesString.isEmpty ? nil : typesString,
            note: entry.note
        )
    }

    private func parseActivityTypes() -> [ActivityType] {
        guard let activityTypes, !activityTypes.isEmpty else { return [] }
        return activityTypes
            .split(separator: ",")
            .compactMap { ActivityType(rawValue: String($0)) }
    }
}
