import Foundation
import Observation

@MainActor
@Observable
final class YearTotalsViewModel {
    private let repository: FitnessRepository

    var year: Int
    var totalWorkouts: Int = 0
    var previousYearWorkouts: Int = 0
    var activityCounts: [ActivityType: Int] = [:]
    var monthSummaries: [MonthSummary] = []
    var activeDaysPercent: Double = 0.0

    var yearDelta: Int {
        totalWorkouts - previousYearWorkouts
    }

    var yearDeltaIsPositive: Bool {
        yearDelta >= 0
    }

    init(repository: FitnessRepository, year: Int) {
        self.repository = repository
        self.year = year
    }

    func loadData() {
        let entries = repository.getEntries()

        // Current year totals
        activityCounts = repository.getYearTotals(year: year)
        totalWorkouts = activityCounts.filter { $0.key != .dayOff }.values.reduce(0, +)

        // Previous year totals for delta
        let prevCounts = repository.getYearTotals(year: year - 1)
        previousYearWorkouts = prevCounts.filter { $0.key != .dayOff }.values.reduce(0, +)

        // Month summaries
        monthSummaries = computeMonthSummaries(entries: entries)

        // Active days percentage
        activeDaysPercent = computeActiveDaysPercent(entries: entries)
    }

    func navigateYear(delta: Int) {
        year += delta
        loadData()
    }

    var canGoBack: Bool {
        year > 2024
    }

    var canGoForward: Bool {
        year < Date().year
    }

    // MARK: - Private

    private func computeMonthSummaries(entries: [Date: DayEntry]) -> [MonthSummary] {
        var summaries: [MonthSummary] = []

        for month in 1...12 {
            let monthDate = Date.from(year: year, month: month, day: 1)
            let days = monthDate.daysInMonth()
            var dayActivities: [Date: [ActivityType]] = [:]
            var workoutCount = 0

            for day in days {
                if let entry = entries[day.startOfDay] {
                    dayActivities[day.startOfDay] = entry.activityTypes
                    let hasWorkout = entry.activityTypes.contains { $0 != .dayOff }
                    if hasWorkout {
                        workoutCount += 1
                    }
                }
            }

            summaries.append(MonthSummary(
                month: monthDate,
                workoutCount: workoutCount,
                dayActivities: dayActivities
            ))
        }

        return summaries
    }

    private func computeActiveDaysPercent(entries: [Date: DayEntry]) -> Double {
        let totalDays = Date.daysInYear(year)
        var activeDays = 0

        let startDate = Date.from(year: year, month: 1, day: 1)
        let today = Date().startOfDay
        let endDate = year == today.year ? today : Date.from(year: year, month: 12, day: 31)

        var current = startDate
        while current <= endDate {
            if let entry = entries[current.startOfDay] {
                let hasWorkout = entry.activityTypes.contains { $0 != .dayOff }
                if hasWorkout {
                    activeDays += 1
                }
            }
            current = Calendar.current.date(byAdding: .day, value: 1, to: current)!
        }

        return totalDays > 0 ? (Double(activeDays) / Double(totalDays)) * 100.0 : 0.0
    }
}
