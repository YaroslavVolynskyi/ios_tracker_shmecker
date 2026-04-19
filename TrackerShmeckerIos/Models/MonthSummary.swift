import Foundation

struct MonthSummary: Identifiable {
    let month: Date // first day of month
    let workoutCount: Int
    let dayActivities: [Date: [ActivityType]]

    var id: Date { month }
}
