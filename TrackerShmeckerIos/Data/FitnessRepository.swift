import Foundation

@MainActor
protocol FitnessRepository {
    func getEntries() -> [Date: DayEntry]
    func logActivity(date: Date, type: ActivityType)
    func addActivity(date: Date, type: ActivityType)
    func updateNote(date: Date, note: String?)
    func getYearTotals(year: Int) -> [ActivityType: Int]
}
