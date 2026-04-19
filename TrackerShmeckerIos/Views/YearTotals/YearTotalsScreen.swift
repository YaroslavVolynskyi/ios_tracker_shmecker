import SwiftUI

struct YearTotalsScreen: View {
    @Bindable var viewModel: YearTotalsViewModel
    var onMonthSelected: (Date) -> Void

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    // Year navigation
                    yearNavigation

                    // Hero total
                    heroSection

                    // Activity pills
                    activityPills

                    // Active days percent
                    Text("\(Int(viewModel.activeDaysPercent))% active days")
                        .font(.subheadline)
                        .foregroundStyle(AppColors.textSecondary)

                    // Mini month grid
                    miniMonthGrid
                }
                .padding(16)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            viewModel.loadData()
        }
    }

    // MARK: - Year Navigation

    private var yearNavigation: some View {
        HStack {
            Button {
                viewModel.navigateYear(delta: -1)
            } label: {
                Image(systemName: "chevron.left")
                    .font(.title3.bold())
                    .foregroundStyle(viewModel.canGoBack ? AppColors.textPrimary : AppColors.textMuted)
            }
            .disabled(!viewModel.canGoBack)

            Spacer()

            Text(String(viewModel.year))
                .font(.title.bold())
                .foregroundStyle(AppColors.textPrimary)

            Spacer()

            Button {
                viewModel.navigateYear(delta: 1)
            } label: {
                Image(systemName: "chevron.right")
                    .font(.title3.bold())
                    .foregroundStyle(viewModel.canGoForward ? AppColors.textPrimary : AppColors.textMuted)
            }
            .disabled(!viewModel.canGoForward)
        }
        .padding(.horizontal, 24)
    }

    // MARK: - Hero Section

    private var heroSection: some View {
        VStack(spacing: 8) {
            Text("\(viewModel.totalWorkouts)")
                .font(.system(size: 64, weight: .bold, design: .rounded))
                .foregroundStyle(AppColors.textPrimary)

            Text("total workouts")
                .font(.subheadline)
                .foregroundStyle(AppColors.textSecondary)

            // Year-over-year delta
            HStack(spacing: 4) {
                Image(systemName: viewModel.yearDeltaIsPositive ? "arrow.up.right" : "arrow.down.right")
                Text("\(abs(viewModel.yearDelta))")
            }
            .font(.callout.bold())
            .foregroundStyle(viewModel.yearDeltaIsPositive ? .green : .red)
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(
                Capsule()
                    .fill(viewModel.yearDeltaIsPositive ? Color.green.opacity(0.12) : Color.red.opacity(0.12))
            )
        }
    }

    // MARK: - Activity Pills

    private var activityPills: some View {
        HStack(spacing: 12) {
            ForEach(ActivityType.allCases.filter { $0 != .dayOff }) { type in
                let count = viewModel.activityCounts[type] ?? 0
                ActivityPill(type: type, count: count)
            }
        }
    }

    // MARK: - Mini Month Grid

    private var miniMonthGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 4), spacing: 12) {
            ForEach(viewModel.monthSummaries) { summary in
                MiniMonthCard(summary: summary) {
                    onMonthSelected(summary.month)
                }
            }
        }
    }
}
