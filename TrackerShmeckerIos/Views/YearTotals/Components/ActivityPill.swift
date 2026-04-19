import SwiftUI

struct ActivityPill: View {
    let type: ActivityType
    let count: Int

    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(type.dotColor)
                .frame(width: 10, height: 10)

            Text(type.label)
                .font(.caption.bold())
                .foregroundStyle(AppColors.textSecondary)

            Text("\(count)")
                .font(.caption.bold())
                .foregroundStyle(AppColors.textPrimary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(
            Capsule()
                .fill(type.buttonBackground)
        )
    }
}
