import SwiftUI

struct MonthBlock: View {
    let monthDate: Date
    let entries: [Date: DayEntry]
    let today: Date
    let selectedDate: Date?
    let monthCounts: [ActivityType: Int]
    var onDayTapped: (Date) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Month header
            monthHeader

            // Day grid
            let days = monthDate.daysInMonth()
            let offset = monthDate.firstDayOfMonthWeekdayOffset

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
                // Empty cells for offset
                ForEach(0..<offset, id: \.self) { _ in
                    Color.clear
                        .aspectRatio(1 / 1.15, contentMode: .fit)
                }

                // Day cells
                ForEach(days, id: \.self) { day in
                    let dayStart = day.startOfDay
                    let entry = entries[dayStart]
                    let isToday = dayStart.isToday
                    let isSelected = selectedDate?.isSameDay(as: dayStart) ?? false

                    DayCell(
                        day: dayStart,
                        entry: entry,
                        isToday: isToday,
                        isSelected: isSelected
                    )
                    .onTapGesture {
                        onDayTapped(dayStart)
                    }
                }
            }
        }
        .padding(.vertical, 8)
    }

    private var monthHeader: some View {
        HStack(spacing: 8) {
            Text(monthHeaderText)
                .font(.headline)
                .foregroundStyle(AppColors.textPrimary)

            // Activity count indicators
            HStack(spacing: 6) {
                ForEach(ActivityType.allCases.filter { monthCounts[$0] ?? 0 > 0 }) { type in
                    HStack(spacing: 2) {
                        Circle()
                            .fill(type.dotColor)
                            .frame(width: 6, height: 6)
                        Text("\(monthCounts[type] ?? 0)")
                            .font(.system(size: 10))
                            .foregroundStyle(AppColors.textMuted)
                    }
                }
            }

            Spacer()
        }
    }

    private var monthHeaderText: String {
        let monthName = monthDate.fullMonthName
        if monthDate.month == 1 {
            return "\(monthName) \(monthDate.year)"
        }
        return monthName
    }
}
