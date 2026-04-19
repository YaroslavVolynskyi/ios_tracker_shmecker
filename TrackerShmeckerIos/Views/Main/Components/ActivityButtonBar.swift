import SwiftUI

struct ActivityButtonBar: View {
    let selectedEntry: DayEntry?
    var onActivityTapped: (ActivityType) -> Void
    var onActivityLongPressed: (ActivityType) -> Void

    var body: some View {
        HStack(spacing: 8) {
            ForEach(ActivityType.allCases) { type in
                ActivityButton(
                    type: type,
                    isActive: selectedEntry?.activityTypes.contains(type) ?? false,
                    onTap: { onActivityTapped(type) },
                    onLongPress: { onActivityLongPressed(type) }
                )
            }
        }
    }
}

private struct ActivityButton: View {
    let type: ActivityType
    let isActive: Bool
    var onTap: () -> Void
    var onLongPress: () -> Void

    @State private var isPressed = false

    var body: some View {
        Text("\(type.emoji) \(type.label)")
            .font(.caption.bold())
            .foregroundStyle(type.buttonForeground)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(type.buttonBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .strokeBorder(
                        type.buttonBorder,
                        lineWidth: isActive ? 3 : 1
                    )
            )
            .scaleEffect(isPressed ? 0.93 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: isPressed)
            .onTapGesture {
                withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
                    isPressed = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                    isPressed = false
                }
                onTap()
            }
            .onLongPressGesture(minimumDuration: 0.4) {
                onLongPress()
            } onPressingChanged: { pressing in
                isPressed = pressing
            }
    }
}
