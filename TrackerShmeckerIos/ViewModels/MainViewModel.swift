import Foundation
import Observation

@MainActor
@Observable
final class MainViewModel {
    private let repository: FitnessRepository

    var months: [Date] = []
    var entries: [Date: DayEntry] = [:]
    var selectedDate: Date?
    var today: Date = Date().startOfDay
    var streakCount: Int = 0
    var lastTenActiveCount: Int = 0
    var yearTotals: [ActivityType: Int] = [:]
    var currentYearMonthCounts: [ActivityType: Int] = [:]

    init(repository: FitnessRepository) {
        self.repository = repository
    }

    func loadData() {
        today = Date().startOfDay
        entries = repository.getEntries()

        // Ensure today has a display entry (DAY_OFF if nothing logged)
        if entries[today] == nil {
            entries[today] = DayEntry(date: today, activityTypes: [.dayOff])
        }

        // Generate months from Jan 2024 to current month
        let startDate = Date.from(year: 2024, month: 1, day: 1)
        months = Date.monthsBetween(from: startDate, to: today)

        // Compute stats
        streakCount = computeStreak()
        lastTenActiveCount = computeLastTenActive()
        yearTotals = repository.getYearTotals(year: today.year)
        currentYearMonthCounts = yearTotals
    }

    func logActivity(_ type: ActivityType) {
        let date = selectedDate ?? today
        repository.logActivity(date: date, type: type)
        loadData()
    }

    func addActivity(_ type: ActivityType) {
        let date = selectedDate ?? today
        repository.addActivity(date: date, type: type)
        loadData()
    }

    func selectDate(_ date: Date?) {
        if let date, date.startOfDay == selectedDate {
            selectedDate = nil
        } else {
            selectedDate = date?.startOfDay
        }
    }

    func updateNote(_ note: String?) {
        guard let selectedDate else { return }
        repository.updateNote(date: selectedDate, note: note)
        loadData()
    }

    var selectedEntry: DayEntry? {
        guard let selectedDate else { return nil }
        return entries[selectedDate]
    }

    func monthWorkoutCounts(for monthDate: Date) -> [ActivityType: Int] {
        let days = monthDate.daysInMonth()
        var counts: [ActivityType: Int] = [:]
        for day in days {
            if let entry = entries[day.startOfDay] {
                for type in entry.activityTypes {
                    counts[type, default: 0] += 1
                }
            }
        }
        return counts
    }

    // MARK: - Private

    private func computeStreak() -> Int {
        var streak = 0
        var currentDate = today

        while true {
            if let entry = entries[currentDate], !entry.activityTypes.isEmpty {
                let hasRealActivity = entry.activityTypes.contains { $0 != .dayOff }
                if hasRealActivity {
                    streak += 1
                } else {
                    break
                }
            } else {
                break
            }
            currentDate = Calendar.current.date(byAdding: .day, value: -1, to: currentDate)!.startOfDay
        }

        return streak
    }

    private func computeLastTenActive() -> Int {
        var count = 0
        for i in 0..<10 {
            let date = Calendar.current.date(byAdding: .day, value: -i, to: today)!.startOfDay
            if let entry = entries[date], !entry.activityTypes.isEmpty {
                let hasRealActivity = entry.activityTypes.contains { $0 != .dayOff }
                if hasRealActivity {
                    count += 1
                }
            }
        }
        return count
    }
}
