import SwiftUI

struct CalendarHeader: View {
    let year: Int
    let activityCounts: [ActivityType: Int]
    var onYearTapped: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            // Year badge
            Button {
                onYearTapped()
            } label: {
                Text(String(year))
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .background(
                        Capsule().fill(Color(hex: 0xAA30C8))
                    )
            }

            // Activity pills
            HStack(spacing: 8) {
                ForEach(ActivityType.allCases.filter { type in
                    type == .gym || (activityCounts[type] ?? 0) > 0
                }) { type in
                    HStack(spacing: 4) {
                        Circle()
                            .fill(type.dotColor)
                            .frame(width: 8, height: 8)
                        Text("\(activityCounts[type] ?? 0)")
                            .font(.caption2)
                            .foregroundStyle(AppColors.textSecondary)
                    }
                }
            }

            Spacer()
        }
        .padding(.vertical, 8)
    }
}
