import SwiftUI

struct StreakLine: View {
    let streakCount: Int
    let lastTenActive: Int

    var body: some View {
        HStack(spacing: 18) {
            // Streak
            HStack(spacing: 6) {
                Text("🔥")
                    .font(.body)
                Text("\(streakCount)")
                    .font(.title3.bold())
                    .foregroundStyle(AppColors.textPrimary)
                Text("day streak")
                    .font(.caption)
                    .foregroundStyle(AppColors.textSecondary)
            }

            // Divider
            Rectangle()
                .fill(AppColors.divider)
                .frame(width: 1, height: 18)

            // Last 10 days
            HStack(spacing: 4) {
                Text("\(lastTenActive)/10")
                    .font(.subheadline.bold())
                    .foregroundStyle(AppColors.textPrimary)
                Text("last 10 days")
                    .font(.caption)
                    .foregroundStyle(AppColors.textSecondary)
            }

            Spacer()
        }
    }
}
