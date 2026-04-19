import Foundation

extension Date {
    private static var mondayStartCalendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.firstWeekday = 2 // Monday
        return calendar
    }

    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }

    var startOfMonth: Date {
        let components = Calendar.current.dateComponents([.year, .month], from: self)
        return Calendar.current.date(from: components)!
    }

    var year: Int {
        Calendar.current.component(.year, from: self)
    }

    var month: Int {
        Calendar.current.component(.month, from: self)
    }

    var day: Int {
        Calendar.current.component(.day, from: self)
    }

    /// Day of week where Monday = 1, Sunday = 7
    var dayOfWeekMondayStart: Int {
        let weekday = Calendar.current.component(.weekday, from: self)
        // Calendar: Sunday=1, Monday=2, ... Saturday=7
        // We want: Monday=1, Tuesday=2, ... Sunday=7
        return weekday == 1 ? 7 : weekday - 1
    }

    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }

    func isSameDay(as other: Date) -> Bool {
        Calendar.current.isDate(self, inSameDayAs: other)
    }

    func isSameMonth(as other: Date) -> Bool {
        self.year == other.year && self.month == other.month
    }

    /// Returns the first day of each month from `start` through `end`.
    static func monthsBetween(from start: Date, to end: Date) -> [Date] {
        var months: [Date] = []
        var current = start.startOfMonth
        let endMonth = end.startOfMonth

        while current <= endMonth {
            months.append(current)
            current = Calendar.current.date(byAdding: .month, value: 1, to: current)!
        }
        return months
    }

    /// Returns all days in the same month as this date.
    func daysInMonth() -> [Date] {
        let range = Calendar.current.range(of: .day, in: .month, for: self)!
        let startOfMonth = self.startOfMonth
        return range.map { day in
            Calendar.current.date(byAdding: .day, value: day - 1, to: startOfMonth)!
        }
    }

    /// Number of days in the given year (365 or 366).
    static func daysInYear(_ year: Int) -> Int {
        let components = DateComponents(year: year, month: 1, day: 1)
        let jan1 = Calendar.current.date(from: components)!
        let nextJan1 = Calendar.current.date(byAdding: .year, value: 1, to: jan1)!
        return Calendar.current.dateComponents([.day], from: jan1, to: nextJan1).day!
    }

    /// The offset (0-based) for the first day of the month in a Monday-start week grid.
    /// Monday = 0, Tuesday = 1, ..., Sunday = 6
    var firstDayOfMonthWeekdayOffset: Int {
        let firstDay = self.startOfMonth
        return firstDay.dayOfWeekMondayStart - 1
    }

    /// Short month name (e.g., "Jan", "Feb")
    var shortMonthName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM"
        return formatter.string(from: self)
    }

    /// Full month name (e.g., "January", "February")
    var fullMonthName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM"
        return formatter.string(from: self)
    }

    /// Formatted as "Mon, Jan 15"
    var dayNoteHeaderFormat: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE, MMM d"
        return formatter.string(from: self)
    }

    /// Creates a date from year, month, day components.
    static func from(year: Int, month: Int, day: Int) -> Date {
        var components = DateComponents()
        components.year = year
        components.month = month
        components.day = day
        return Calendar.current.date(from: components)!
    }
}
