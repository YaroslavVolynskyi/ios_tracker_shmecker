import SwiftUI

struct WeekdayRow: View {
    let today: Date
    let selectedDate: Date?

    private let weekdays = ["M", "T", "W", "T", "F", "S", "S"]

    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 0) {
            ForEach(0..<7, id: \.self) { index in
                let dayIndex = index + 1 // Monday=1, Sunday=7
                ZStack {
                    if today.dayOfWeekMondayStart == dayIndex {
                        Circle()
                            .fill(AppColors.todayRing)
                            .frame(width: 24, height: 24)
                    } else if let selected = selectedDate,
                              selected.dayOfWeekMondayStart == dayIndex {
                        Circle()
                            .fill(AppColors.selectedRing)
                            .frame(width: 24, height: 24)
                    }

                    Text(weekdays[index])
                        .font(.caption.bold())
                        .foregroundStyle(
                            today.dayOfWeekMondayStart == dayIndex
                                ? .white
                                : AppColors.textMuted
                        )
                }
                .frame(height: 28)
            }
        }
    }
}
