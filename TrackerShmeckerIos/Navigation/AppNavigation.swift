import SwiftUI
import SwiftData

enum AppRoute: Hashable {
    case yearTotals(year: Int)
}

struct AppNavigation: View {
    @Environment(\.modelContext) private var modelContext
    @State private var path: [AppRoute] = []
    @State private var mainViewModel: MainViewModel?
    @State private var scrollToMonth: Date?

    var body: some View {
        NavigationStack(path: $path) {
            if let viewModel = mainViewModel {
                MainScreen(
                    viewModel: viewModel,
                    scrollToMonth: $scrollToMonth,
                    onYearTapped: { year in
                        path.append(.yearTotals(year: year))
                    }
                )
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .yearTotals(let year):
                        YearTotalsScreen(
                            viewModel: YearTotalsViewModel(
                                repository: SwiftDataFitnessRepository(modelContext: modelContext),
                                year: year
                            ),
                            onMonthSelected: { selectedMonth in
                                scrollToMonth = selectedMonth
                                path.removeLast()
                            }
                        )
                    }
                }
            }
        }
        .onAppear {
            if mainViewModel == nil {
                let repository = SwiftDataFitnessRepository(modelContext: modelContext)
                mainViewModel = MainViewModel(repository: repository)
                mainViewModel?.loadData()
            }
        }
    }
}
