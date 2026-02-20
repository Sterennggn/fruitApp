import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var viewModel: FruitViewModel

    var body: some View {
        TabView {
            ForEach(viewModel.fruits) { fruit in
                OnboardingCardView(fruit: fruit)
            }
        }
        .tabViewStyle(.page)
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }
}

struct OnboardingCardView: View {
    let fruit: Fruit
    @AppStorage("isOnboardingCompleted") var isOnboardingCompleted = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(fruit.image)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: 260)
                .shadow(color: .black.opacity(0.15), radius: 20, x: 0, y: 10)

            Text(fruit.title)
                .font(.largeTitle)
                .fontWeight(.heavy)
                .foregroundColor(.white)

            Text(fruit.headline)
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.white.opacity(0.9))
                .padding(.horizontal, 16)

            Button(action: {
                isOnboardingCompleted = true
            }) {
                HStack(spacing: 8) {
                    Text("Start")
                        .fontWeight(.semibold)
                    Image(systemName: "arrow.right.circle")
                }
                .foregroundColor(.white)
                .padding(.vertical, 14)
                .padding(.horizontal, 28)
                .overlay(
                    Capsule().stroke(Color.white, lineWidth: 1.5)
                )
            }

            Spacer()
        }
        .padding(.vertical, 20)
        .padding(.horizontal, 20)
        .background(
            LinearGradient(
                colors: fruit.gradientColors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        )
        .padding(.horizontal, 20)
        .padding(.vertical, 60)
    }
}
