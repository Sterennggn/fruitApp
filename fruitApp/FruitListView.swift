import SwiftUI

struct FruitListView: View {
    @EnvironmentObject var viewModel: FruitViewModel
    @State private var showSettings = false
    @AppStorage("isOnboardingCompleted") var isOnboardingCompleted = true

    var body: some View {
        NavigationView {
            List(viewModel.fruits) { fruit in
                NavigationLink(destination: FruitDetailView(fruit: fruit)) {
                    FruitRowView(fruit: fruit)
                }
            }
            .navigationTitle("Fruits")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { isOnboardingCompleted = false }) {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                            Text("Menu")
                        }
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showSettings = true }) {
                        Image(systemName: "slider.horizontal.3")
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
        }
    }
}

struct FruitRowView: View {
    let fruit: Fruit

    var body: some View {
        HStack(spacing: 12) {
            Image(fruit.image)
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
                .background(
                    LinearGradient(
                        colors: fruit.gradientColors,
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(fruit.title)
                    .font(.title2)
                    .fontWeight(.bold)

                Text(fruit.headline)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 4)
    }
}
