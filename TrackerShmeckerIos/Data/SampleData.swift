import Foundation
import SwiftData

struct SampleData {
    static func seed(context: ModelContext) {
        let entries = generateEntries()
        for entry in entries {
            context.insert(entry)
        }
        try? context.save()
    }

    static func needsSeeding(context: ModelContext) -> Bool {
        let descriptor = FetchDescriptor<DayEntryEntity>()
        let count = (try? context.fetchCount(descriptor)) ?? 0
        return count == 0
    }

    private static func generateEntries() -> [DayEntryEntity] {
        var entries: [DayEntryEntity] = []

        // April 2024 - April 2026
        let patterns: [(year: Int, month: Int, data: [(day: Int, types: String, note: String?)])] = [
            // April 2024
            (2024, 4, [
                (1, "gym", nil), (2, "dayOff", nil), (3, "tennis", nil),
                (5, "gym", nil), (7, "pool", nil), (8, "gym", nil),
                (10, "tennis", nil), (11, "gym", "80.5 kg"), (12, "dayOff", nil),
                (14, "pool", nil), (15, "gym", nil), (17, "gym,tennis", nil),
                (18, "dayOff", nil), (19, "gym", nil), (21, "tennis", nil),
                (22, "gym", nil), (24, "pool", nil), (25, "gym", "79.8 kg"),
                (26, "dayOff", nil), (28, "gym", nil), (29, "tennis", nil),
                (30, "gym", nil),
            ]),
            // May 2024
            (2024, 5, [
                (1, "gym", nil), (2, "tennis", nil), (3, "dayOff", nil),
                (5, "gym", nil), (6, "pool", nil), (8, "gym", nil),
                (9, "tennis", nil), (10, "gym", "80.2 kg, 14% fat"),
                (12, "dayOff", nil), (13, "gym", nil), (14, "pool", nil),
                (16, "gym", nil), (17, "tennis", nil), (19, "dayOff", nil),
                (20, "gym", nil), (21, "gym,pool", nil), (23, "tennis", nil),
                (24, "gym", "79.5 kg"), (26, "dayOff", nil), (27, "gym", nil),
                (28, "pool", nil), (30, "gym", nil), (31, "tennis", nil),
            ]),
            // June 2024
            (2024, 6, [
                (1, "dayOff", nil), (3, "gym", nil), (4, "tennis", nil),
                (5, "gym", nil), (7, "pool", nil), (8, "dayOff", nil),
                (10, "gym", "79.0 kg"), (11, "tennis", nil), (12, "gym", nil),
                (14, "gym,tennis", nil), (15, "dayOff", nil), (17, "gym", nil),
                (18, "pool", nil), (19, "gym", nil), (21, "tennis", nil),
                (22, "dayOff", nil), (24, "gym", nil), (25, "gym", nil),
                (26, "pool", nil), (28, "gym", "78.5 kg, 13% fat"),
            ]),
            // July 2024
            (2024, 7, [
                (1, "gym", nil), (2, "tennis", nil), (3, "dayOff", nil),
                (5, "gym", nil), (6, "pool", nil), (8, "gym", nil),
                (9, "tennis,pool", nil), (10, "dayOff", nil), (12, "gym", nil),
                (13, "gym", nil), (15, "tennis", nil), (16, "gym", "78.2 kg"),
                (18, "dayOff", nil), (19, "gym", nil), (20, "pool", nil),
                (22, "gym", nil), (23, "tennis", nil), (25, "gym", nil),
                (26, "dayOff", nil), (28, "gym", nil), (29, "pool", nil),
                (31, "gym", nil),
            ]),
            // August 2024
            (2024, 8, [
                (1, "tennis", nil), (2, "gym", nil), (3, "dayOff", nil),
                (5, "gym", nil), (6, "pool", nil), (7, "gym", nil),
                (9, "tennis", nil), (10, "dayOff", nil), (12, "gym", nil),
                (13, "gym,pool", nil), (14, "tennis", nil), (16, "gym", "78.0 kg"),
                (17, "dayOff", nil), (19, "gym", nil), (20, "pool", nil),
                (22, "gym", nil), (23, "tennis", nil), (24, "dayOff", nil),
                (26, "gym", nil), (27, "gym", nil), (29, "tennis", nil),
                (30, "gym", "77.8 kg, 12.5% fat"),
            ]),
            // September 2024
            (2024, 9, [
                (2, "gym", nil), (3, "tennis", nil), (4, "gym", nil),
                (6, "pool", nil), (7, "dayOff", nil), (9, "gym", nil),
                (10, "tennis", nil), (11, "gym", nil), (13, "gym,pool", nil),
                (14, "dayOff", nil), (16, "gym", "77.5 kg"), (17, "tennis", nil),
                (18, "gym", nil), (20, "pool", nil), (21, "dayOff", nil),
                (23, "gym", nil), (24, "gym", nil), (25, "tennis", nil),
                (27, "gym", nil), (28, "dayOff", nil), (30, "gym", nil),
            ]),
            // October 2024
            (2024, 10, [
                (1, "tennis", nil), (2, "gym", nil), (4, "pool", nil),
                (5, "dayOff", nil), (7, "gym", nil), (8, "gym", nil),
                (9, "tennis", nil), (11, "gym", "77.2 kg"), (12, "dayOff", nil),
                (14, "gym", nil), (15, "pool", nil), (16, "gym", nil),
                (18, "tennis", nil), (19, "dayOff", nil), (21, "gym", nil),
                (22, "gym,tennis", nil), (23, "pool", nil), (25, "gym", nil),
                (26, "dayOff", nil), (28, "gym", nil), (29, "tennis", nil),
                (31, "gym", "77.0 kg, 12% fat"),
            ]),
            // November 2024
            (2024, 11, [
                (1, "dayOff", nil), (4, "gym", nil), (5, "tennis", nil),
                (6, "gym", nil), (8, "pool", nil), (9, "dayOff", nil),
                (11, "gym", nil), (12, "gym", nil), (13, "tennis", nil),
                (15, "gym", "76.8 kg"), (16, "dayOff", nil), (18, "gym", nil),
                (19, "pool", nil), (20, "gym", nil), (22, "tennis", nil),
                (23, "dayOff", nil), (25, "gym", nil), (26, "gym,pool", nil),
                (27, "tennis", nil), (29, "gym", nil), (30, "dayOff", nil),
            ]),
            // December 2024
            (2024, 12, [
                (2, "gym", nil), (3, "tennis", nil), (4, "gym", nil),
                (6, "pool", nil), (7, "dayOff", nil), (9, "gym", nil),
                (10, "gym", nil), (11, "tennis", nil), (13, "gym", "76.5 kg"),
                (14, "dayOff", nil), (16, "gym", nil), (17, "pool", nil),
                (18, "gym", nil), (20, "tennis", nil), (21, "dayOff", nil),
                (23, "gym", nil), (24, "dayOff", nil), (26, "dayOff", nil),
                (27, "gym", nil), (30, "gym", "76.2 kg, 11.5% fat"),
            ]),
            // January 2025
            (2025, 1, [
                (2, "gym", nil), (3, "tennis", nil), (4, "dayOff", nil),
                (6, "gym", nil), (7, "pool", nil), (8, "gym", nil),
                (10, "tennis", nil), (11, "dayOff", nil), (13, "gym", nil),
                (14, "gym", nil), (15, "pool", nil), (17, "gym", "76.0 kg"),
                (18, "dayOff", nil), (20, "gym", nil), (21, "tennis", nil),
                (22, "gym", nil), (24, "gym,pool", nil), (25, "dayOff", nil),
                (27, "gym", nil), (28, "tennis", nil), (29, "gym", nil),
                (31, "gym", nil),
            ]),
            // February 2025
            (2025, 2, [
                (1, "dayOff", nil), (3, "gym", nil), (4, "tennis", nil),
                (5, "gym", nil), (7, "pool", nil), (8, "dayOff", nil),
                (10, "gym", nil), (11, "gym", nil), (12, "tennis", nil),
                (14, "gym", "75.8 kg"), (15, "dayOff", nil), (17, "gym", nil),
                (18, "pool", nil), (19, "gym", nil), (21, "tennis", nil),
                (22, "dayOff", nil), (24, "gym", nil), (25, "gym,tennis", nil),
                (26, "pool", nil), (28, "gym", "75.5 kg, 11% fat"),
            ]),
            // March 2025
            (2025, 3, [
                (1, "dayOff", nil), (3, "gym", nil), (4, "tennis", nil),
                (5, "gym", nil), (7, "pool", nil), (8, "dayOff", nil),
                (10, "gym", nil), (11, "gym", nil), (12, "tennis", nil),
                (14, "gym", nil), (15, "dayOff", nil), (17, "gym", "75.2 kg"),
                (18, "pool", nil), (19, "gym", nil), (21, "tennis", nil),
                (22, "dayOff", nil), (24, "gym", nil), (25, "gym", nil),
                (26, "tennis", nil), (28, "gym,pool", nil), (29, "dayOff", nil),
                (31, "gym", nil),
            ]),
            // April 2025
            (2025, 4, [
                (1, "tennis", nil), (2, "gym", nil), (4, "pool", nil),
                (5, "dayOff", nil), (7, "gym", nil), (8, "gym", nil),
                (9, "tennis", nil), (11, "gym", "75.0 kg"), (12, "dayOff", nil),
                (14, "gym", nil), (15, "pool", nil), (16, "gym", nil),
                (18, "tennis", nil), (19, "dayOff", nil), (21, "gym", nil),
                (22, "gym,tennis", nil), (23, "pool", nil), (25, "gym", nil),
                (26, "dayOff", nil), (28, "gym", nil), (29, "tennis", nil),
                (30, "gym", nil),
            ]),
            // May 2025
            (2025, 5, [
                (1, "dayOff", nil), (2, "gym", nil), (5, "gym", nil),
                (6, "tennis", nil), (7, "gym", nil), (9, "pool", nil),
                (10, "dayOff", nil), (12, "gym", nil), (13, "gym", nil),
                (14, "tennis", nil), (16, "gym", "74.8 kg"), (17, "dayOff", nil),
                (19, "gym", nil), (20, "pool", nil), (21, "gym", nil),
                (23, "tennis", nil), (24, "dayOff", nil), (26, "gym", nil),
                (27, "gym,pool", nil), (28, "tennis", nil), (30, "gym", nil),
            ]),
            // June 2025
            (2025, 6, [
                (2, "gym", nil), (3, "tennis", nil), (4, "gym", nil),
                (6, "pool", nil), (7, "dayOff", nil), (9, "gym", nil),
                (10, "gym", nil), (11, "tennis", nil), (13, "gym", "74.5 kg, 10.5% fat"),
                (14, "dayOff", nil), (16, "gym", nil), (17, "pool", nil),
                (18, "gym", nil), (20, "tennis", nil), (21, "dayOff", nil),
                (23, "gym", nil), (24, "gym", nil), (25, "tennis,pool", nil),
                (27, "gym", nil), (28, "dayOff", nil), (30, "gym", nil),
            ]),
            // July 2025
            (2025, 7, [
                (1, "tennis", nil), (2, "gym", nil), (4, "pool", nil),
                (5, "dayOff", nil), (7, "gym", nil), (8, "gym", nil),
                (9, "tennis", nil), (11, "gym", nil), (12, "dayOff", nil),
                (14, "gym", "74.2 kg"), (15, "pool", nil), (16, "gym", nil),
                (18, "tennis", nil), (19, "dayOff", nil), (21, "gym", nil),
                (22, "gym,tennis", nil), (23, "pool", nil), (25, "gym", nil),
                (26, "dayOff", nil), (28, "gym", nil), (29, "tennis", nil),
                (31, "gym", nil),
            ]),
            // August 2025
            (2025, 8, [
                (1, "pool", nil), (2, "dayOff", nil), (4, "gym", nil),
                (5, "gym", nil), (6, "tennis", nil), (8, "gym", nil),
                (9, "dayOff", nil), (11, "gym", nil), (12, "pool", nil),
                (13, "gym", nil), (15, "tennis", nil), (16, "dayOff", nil),
                (18, "gym", "74.0 kg"), (19, "gym", nil), (20, "tennis", nil),
                (22, "gym,pool", nil), (23, "dayOff", nil), (25, "gym", nil),
                (26, "tennis", nil), (27, "gym", nil), (29, "pool", nil),
                (30, "dayOff", nil),
            ]),
            // September 2025
            (2025, 9, [
                (1, "gym", nil), (2, "tennis", nil), (3, "gym", nil),
                (5, "pool", nil), (6, "dayOff", nil), (8, "gym", nil),
                (9, "gym", nil), (10, "tennis", nil), (12, "gym", "73.8 kg, 10% fat"),
                (13, "dayOff", nil), (15, "gym", nil), (16, "pool", nil),
                (17, "gym", nil), (19, "tennis", nil), (20, "dayOff", nil),
                (22, "gym", nil), (23, "gym,tennis", nil), (24, "pool", nil),
                (26, "gym", nil), (27, "dayOff", nil), (29, "gym", nil),
                (30, "tennis", nil),
            ]),
            // October 2025
            (2025, 10, [
                (1, "gym", nil), (3, "pool", nil), (4, "dayOff", nil),
                (6, "gym", nil), (7, "gym", nil), (8, "tennis", nil),
                (10, "gym", nil), (11, "dayOff", nil), (13, "gym", nil),
                (14, "pool", nil), (15, "gym", "73.5 kg"), (17, "tennis", nil),
                (18, "dayOff", nil), (20, "gym", nil), (21, "gym", nil),
                (22, "tennis,pool", nil), (24, "gym", nil), (25, "dayOff", nil),
                (27, "gym", nil), (28, "tennis", nil), (29, "gym", nil),
                (31, "gym", nil),
            ]),
            // November 2025
            (2025, 11, [
                (1, "dayOff", nil), (3, "gym", nil), (4, "tennis", nil),
                (5, "gym", nil), (7, "pool", nil), (8, "dayOff", nil),
                (10, "gym", nil), (11, "gym", nil), (12, "tennis", nil),
                (14, "gym", "73.2 kg"), (15, "dayOff", nil), (17, "gym", nil),
                (18, "pool", nil), (19, "gym", nil), (21, "tennis", nil),
                (22, "dayOff", nil), (24, "gym", nil), (25, "gym,pool", nil),
                (26, "tennis", nil), (28, "gym", nil), (29, "dayOff", nil),
            ]),
            // December 2025
            (2025, 12, [
                (1, "gym", nil), (2, "tennis", nil), (3, "gym", nil),
                (5, "pool", nil), (6, "dayOff", nil), (8, "gym", nil),
                (9, "gym", nil), (10, "tennis", nil), (12, "gym", "73.0 kg, 9.5% fat"),
                (13, "dayOff", nil), (15, "gym", nil), (16, "pool", nil),
                (17, "gym", nil), (19, "tennis", nil), (20, "dayOff", nil),
                (22, "gym", nil), (23, "gym", nil), (24, "dayOff", nil),
                (26, "dayOff", nil), (29, "gym", nil), (30, "tennis", nil),
                (31, "gym", nil),
            ]),
            // January 2026
            (2026, 1, [
                (2, "gym", nil), (3, "dayOff", nil), (5, "gym", nil),
                (6, "tennis", nil), (7, "gym", nil), (9, "pool", nil),
                (10, "dayOff", nil), (12, "gym", nil), (13, "gym", nil),
                (14, "tennis", nil), (16, "gym", "72.8 kg"), (17, "dayOff", nil),
                (19, "gym", nil), (20, "pool", nil), (21, "gym", nil),
                (23, "tennis", nil), (24, "dayOff", nil), (26, "gym", nil),
                (27, "gym,tennis", nil), (28, "pool", nil), (30, "gym", nil),
            ]),
            // February 2026
            (2026, 2, [
                (2, "gym", nil), (3, "tennis", nil), (4, "gym", nil),
                (6, "pool", nil), (7, "dayOff", nil), (9, "gym", nil),
                (10, "gym", nil), (11, "tennis", nil), (13, "gym", "72.5 kg, 9% fat"),
                (14, "dayOff", nil), (16, "gym", nil), (17, "pool", nil),
                (18, "gym", nil), (20, "tennis", nil), (21, "dayOff", nil),
                (23, "gym", nil), (24, "gym", nil), (25, "tennis", nil),
                (27, "gym,pool", nil), (28, "dayOff", nil),
            ]),
            // March 2026
            (2026, 3, [
                (2, "gym", nil), (3, "tennis", nil), (4, "gym", nil),
                (6, "pool", nil), (7, "dayOff", nil), (9, "gym", nil),
                (10, "gym", nil), (11, "tennis", nil), (13, "gym", nil),
                (14, "dayOff", nil), (16, "gym", "72.2 kg"), (17, "pool", nil),
                (18, "gym", nil), (20, "tennis", nil), (21, "dayOff", nil),
                (23, "gym", nil), (24, "gym,tennis", nil), (25, "pool", nil),
                (27, "gym", nil), (28, "dayOff", nil), (30, "gym", nil),
                (31, "tennis", nil),
            ]),
            // April 2026 (partial - up to the 18th)
            (2026, 4, [
                (1, "gym", nil), (2, "tennis", nil), (3, "dayOff", nil),
                (6, "gym", nil), (7, "pool", nil), (8, "gym", nil),
                (9, "tennis", nil), (10, "dayOff", nil), (13, "gym", nil),
                (14, "gym", nil), (15, "tennis", nil), (16, "gym", "72.0 kg, 8.5% fat"),
                (17, "dayOff", nil),
            ]),
        ]

        for monthData in patterns {
            for dayData in monthData.data {
                let date = Date.from(year: monthData.year, month: monthData.month, day: dayData.day)
                let entity = DayEntryEntity(
                    date: date,
                    activityTypes: dayData.types,
                    note: dayData.note
                )
                entries.append(entity)
            }
        }

        return entries
    }
}
