import SwiftUI

struct MiniMonthCard: View {
    let summary: MonthSummary
    var onTap: () -> Void

    var body: some View {
        VStack(spacing: 6) {
            // Month label
            Text(summary.month.shortMonthName)
                .font(.caption2.bold())
                .foregroundStyle(AppColors.textSecondary)

            // Day dot grid
            let days = summary.month.daysInMonth()
            let offset = summary.month.firstDayOfMonthWeekdayOffset

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 2), count: 7), spacing: 2) {
                // Empty offset cells
                ForEach(0..<offset, id: \.self) { _ in
                    Color.clear
                        .frame(width: 6, height: 6)
                }

                // Day dots
                ForEach(days, id: \.self) { day in
                    let dayStart = day.startOfDay
                    let activities = summary.dayActivities[dayStart]
                    let dotColor = dotColorFor(activities: activities)

                    Circle()
                        .fill(dotColor)
                        .frame(width: 6, height: 6)
                }
            }
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(AppColors.card)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(AppColors.divider, lineWidth: 0.5)
        )
        .onTapGesture {
            onTap()
        }
    }

    private func dotColorFor(activities: [ActivityType]?) -> Color {
        guard let activities, !activities.isEmpty else {
            return AppColors.emptyCell
        }
        // Use primary activity's dot color
        return activities.first?.dotColor ?? AppColors.emptyCell
    }
}
