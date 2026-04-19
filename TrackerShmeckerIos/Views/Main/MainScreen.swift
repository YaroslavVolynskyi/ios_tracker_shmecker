import SwiftUI

struct MainScreen: View {
    @Bindable var viewModel: MainViewModel
    @Binding var scrollToMonth: Date?
    var onYearTapped: (Int) -> Void

    @State private var showScrollToToday = false

    var body: some View {
        ZStack(alignment: .bottom) {
            // Background
            AppColors.background
                .ignoresSafeArea()

            // Scrollable calendar content
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 16) {
                        // Calendar header
                        CalendarHeader(
                            year: viewModel.today.year,
                            activityCounts: viewModel.currentYearMonthCounts,
                            onYearTapped: { onYearTapped(viewModel.today.year) }
                        )

                        // Weekday header row
                        WeekdayRow(today: viewModel.today, selectedDate: viewModel.selectedDate)

                        // Month blocks
                        ForEach(viewModel.months, id: \.self) { monthDate in
                            MonthBlock(
                                monthDate: monthDate,
                                entries: viewModel.entries,
                                today: viewModel.today,
                                selectedDate: viewModel.selectedDate,
                                monthCounts: viewModel.monthWorkoutCounts(for: monthDate),
                                onDayTapped: { date in
                                    viewModel.selectDate(date)
                                }
                            )
                            .id(monthDate)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.bottom, 200)
                }
                .onAppear {
                    scrollToCurrentMonth(proxy: proxy)
                }
                .onChange(of: scrollToMonth) { _, newValue in
                    if let month = newValue {
                        withAnimation {
                            proxy.scrollTo(month, anchor: .top)
                        }
                        scrollToMonth = nil
                    }
                }
            }

            // Gradient fade above bottom bar
            VStack(spacing: 0) {
                Spacer()
                LinearGradient(
                    colors: [AppColors.background.opacity(0), AppColors.background],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 40)
                .allowsHitTesting(false)

                // Bottom bar
                bottomBar
            }

            // Day note card overlay
            if viewModel.selectedDate != nil, let entry = viewModel.selectedEntry {
                DayNoteCard(
                    entry: entry,
                    onNoteSaved: { note in
                        viewModel.updateNote(note)
                    },
                    onDismiss: {
                        viewModel.selectDate(nil)
                    }
                )
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .animation(.spring(response: 0.35, dampingFraction: 0.8), value: viewModel.selectedDate)
            }
        }
        .navigationBarHidden(true)
    }

    // MARK: - Bottom Bar

    private var bottomBar: some View {
        VStack(spacing: 12) {
            StreakLine(
                streakCount: viewModel.streakCount,
                lastTenActive: viewModel.lastTenActiveCount
            )

            ActivityButtonBar(
                selectedEntry: viewModel.entries[viewModel.selectedDate ?? viewModel.today],
                onActivityTapped: { type in
                    viewModel.logActivity(type)
                },
                onActivityLongPressed: { type in
                    viewModel.addActivity(type)
                }
            )
        }
        .padding(.horizontal, 16)
        .padding(.top, 16)
        .padding(.bottom, 24)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(hex: 0xAA30C8, alpha: 0.08))
                .background(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(.ultraThinMaterial)
                )
                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        )
    }

    private func scrollToCurrentMonth(proxy: ScrollViewProxy) {
        let currentMonth = viewModel.today.startOfMonth
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            proxy.scrollTo(currentMonth, anchor: .top)
        }
    }
}
