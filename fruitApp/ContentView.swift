
import SwiftUI

struct ContentView: View {
    @AppStorage("isOnboardingCompleted") var isOnboardingCompleted = false
    @StateObject var viewModel = FruitViewModel()

    var body: some View {
        if isOnboardingCompleted {
            FruitListView()
                .environmentObject(viewModel)
        } else {
            OnboardingView()
                .environmentObject(viewModel)
        }
    }
}
