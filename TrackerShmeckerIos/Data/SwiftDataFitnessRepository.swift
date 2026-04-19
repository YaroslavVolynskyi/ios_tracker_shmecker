import Foundation
import SwiftData

@MainActor
@Observable
final class SwiftDataFitnessRepository: FitnessRepository {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func getEntries() -> [Date: DayEntry] {
        let descriptor = FetchDescriptor<DayEntryEntity>(
            sortBy: [SortDescriptor(\.date)]
        )
        let entities = (try? modelContext.fetch(descriptor)) ?? []
        var result: [Date: DayEntry] = [:]
        for entity in entities {
            let entry = entity.toDayEntry()
            result[entry.date.startOfDay] = entry
        }
        return result
    }

    func logActivity(date: Date, type: ActivityType) {
        let dayDate = date.startOfDay
        let entity = fetchOrCreate(date: dayDate)
        entity.activityTypes = type.rawValue
        save()
    }

    func addActivity(date: Date, type: ActivityType) {
        let dayDate = date.startOfDay
        let entity = fetchOrCreate(date: dayDate)
        var types = parseTypes(entity.activityTypes)

        if let index = types.firstIndex(of: type) {
            types.remove(at: index)
        } else {
            types.append(type)
        }

        entity.activityTypes = types.isEmpty ? nil : types.map(\.rawValue).joined(separator: ",")
        save()
    }

    func updateNote(date: Date, note: String?) {
        let dayDate = date.startOfDay
        let entity = fetchOrCreate(date: dayDate)
        entity.note = (note?.isEmpty ?? true) ? nil : note
        save()
    }

    func getYearTotals(year: Int) -> [ActivityType: Int] {
        let startDate = Date.from(year: year, month: 1, day: 1)
        let endDate = Date.from(year: year + 1, month: 1, day: 1)

        var descriptor = FetchDescriptor<DayEntryEntity>(
            predicate: #Predicate<DayEntryEntity> { entity in
                entity.date >= startDate && entity.date < endDate
            }
        )
        descriptor.sortBy = [SortDescriptor(\.date)]

        let entities = (try? modelContext.fetch(descriptor)) ?? []
        var counts: [ActivityType: Int] = [:]

        for entity in entities {
            let types = parseTypes(entity.activityTypes)
            for type in types {
                counts[type, default: 0] += 1
            }
        }
        return counts
    }

    // MARK: - Private

    private func fetchOrCreate(date: Date) -> DayEntryEntity {
        let dayDate = date.startOfDay
        var descriptor = FetchDescriptor<DayEntryEntity>(
            predicate: #Predicate<DayEntryEntity> { entity in
                entity.date == dayDate
            }
        )
        descriptor.fetchLimit = 1

        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }

        let entity = DayEntryEntity(date: dayDate)
        modelContext.insert(entity)
        return entity
    }

    private func parseTypes(_ typesString: String?) -> [ActivityType] {
        guard let typesString, !typesString.isEmpty else { return [] }
        return typesString
            .split(separator: ",")
            .compactMap { ActivityType(rawValue: String($0)) }
    }

    private func save() {
        try? modelContext.save()
    }
}
