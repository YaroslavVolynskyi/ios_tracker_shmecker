import SwiftUI

struct DayCell: View {
    let day: Date
    let entry: DayEntry?
    let isToday: Bool
    let isSelected: Bool

    private var activities: [ActivityType] {
        entry?.activityTypes ?? []
    }

    var body: some View {
        GeometryReader { geometry in
            let size = geometry.size

            ZStack {
                // Background
                cellBackground(size: size)

                // Content
                VStack(spacing: 2) {
                    // Day number
                    Text("\(day.day)")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(foregroundColor)

                    // Note indicator dot
                    if entry?.hasNote == true {
                        Circle()
                            .fill(Color.white.opacity(0.9))
                            .frame(width: 4, height: 4)
                    }

                    Spacer(minLength: 0)

                    // Activity label (only for single activity)
                    if activities.count == 1, let activity = activities.first {
                        Text(activity.label.uppercased())
                            .font(.system(size: 7, weight: .semibold))
                            .foregroundStyle(foregroundColor.opacity(0.8))
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                    }
                }
                .padding(.vertical, 4)
                .padding(.horizontal, 2)
            }
            .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
            .overlay(borderOverlay)
        }
        .aspectRatio(1 / 1.15, contentMode: .fit)
    }

    // MARK: - Background

    @ViewBuilder
    private func cellBackground(size: CGSize) -> some View {
        if activities.isEmpty {
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(AppColors.emptyCell)
        } else if activities.count == 1 {
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(activities[0].cellColor)
        } else if activities.count == 2 {
            Canvas { context, canvasSize in
                // Diagonal split - top-left triangle
                let topLeft = Path { path in
                    path.move(to: .zero)
                    path.addLine(to: CGPoint(x: canvasSize.width, y: 0))
                    path.addLine(to: CGPoint(x: 0, y: canvasSize.height))
                    path.closeSubpath()
                }
                context.fill(topLeft, with: .color(activities[0].cellColor))

                // Bottom-right triangle
                let bottomRight = Path { path in
                    path.move(to: CGPoint(x: canvasSize.width, y: 0))
                    path.addLine(to: CGPoint(x: canvasSize.width, y: canvasSize.height))
                    path.addLine(to: CGPoint(x: 0, y: canvasSize.height))
                    path.closeSubpath()
                }
                context.fill(bottomRight, with: .color(activities[1].cellColor))
            }
            .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
        } else {
            // 3+ activities - Y-shaped sectors (120 degrees each)
            Canvas { context, canvasSize in
                let center = CGPoint(x: canvasSize.width / 2, y: canvasSize.height / 2)
                let radius = max(canvasSize.width, canvasSize.height)
                let count = min(activities.count, 4)
                let angleStep = 360.0 / Double(count)

                for i in 0..<count {
                    let startAngle = Angle(degrees: -90 + Double(i) * angleStep)
                    let endAngle = Angle(degrees: -90 + Double(i + 1) * angleStep)

                    let sector = Path { path in
                        path.move(to: center)
                        path.addArc(
                            center: center,
                            radius: radius,
                            startAngle: startAngle,
                            endAngle: endAngle,
                            clockwise: false
                        )
                        path.closeSubpath()
                    }
                    context.fill(sector, with: .color(activities[i].cellColor))
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
        }
    }

    // MARK: - Border

    @ViewBuilder
    private var borderOverlay: some View {
        if isToday {
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .strokeBorder(AppColors.todayRing, lineWidth: 2.5)
                .padding(0.5)
                .overlay(
                    RoundedRectangle(cornerRadius: 5, style: .continuous)
                        .strokeBorder(
                            activities.first?.borderColor ?? AppColors.todayRing,
                            lineWidth: 1.5
                        )
                        .padding(3)
                )
        } else if isSelected {
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .strokeBorder(AppColors.selectedRing, lineWidth: 2)
        }
    }

    // MARK: - Colors

    private var foregroundColor: Color {
        if activities.isEmpty {
            return AppColors.textMuted
        }
        return activities.first?.cellForeground ?? .white
    }
}
