import SwiftUI

struct FruitDetailView: View {
    let fruit: Fruit
    @State private var isNutritionExpanded = false

    private let nutritionLabels = ["Energy", "Sugar", "Fat", "Protein", "Vitamins", "Minerals"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                ZStack {
                    LinearGradient(
                        colors: fruit.gradientColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    Image(fruit.image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .padding(.top, 40)
                        .shadow(color: .black.opacity(0.2), radius: 16, x: 0, y: 8)
                }
                .frame(height: 320)

                VStack(alignment: .leading, spacing: 20) {

                    Text(fruit.title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(fruit.gradientColors.last ?? .accentColor)

                    Text(fruit.headline)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)

                    DisclosureGroup(
                        isExpanded: $isNutritionExpanded,
                        content: {
                            VStack(spacing: 0) {
                                ForEach(0 ..< min(nutritionLabels.count, fruit.nutrition.count), id: \.self) { i in
                                    HStack {
                                        Image(systemName: "info.circle")
                                            .foregroundColor(fruit.gradientColors.last ?? .accentColor)
                                        Text(nutritionLabels[i])
                                            .foregroundColor(fruit.gradientColors.last ?? .accentColor)
                                        Spacer()
                                        Text(fruit.nutrition[i])
                                            .multilineTextAlignment(.trailing)
                                            .foregroundColor(.primary)
                                    }
                                    .font(.footnote)
                                    .padding(.vertical, 8)
                                    if i < nutritionLabels.count - 1 {
                                        Divider()
                                    }
                                }
                            }
                            .padding(.top, 4)
                        },
                        label: {
                            Text("Nutritional value per 100g")
                                .font(.subheadline)
                                .foregroundColor(.primary)
                        }
                    )
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                    Text("LEARN MORE ABOUT \(fruit.title.uppercased())")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(fruit.gradientColors.last ?? .accentColor)

                    Text(fruit.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .lineSpacing(4)
                }
                .padding()
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarTitleDisplayMode(.inline)
    }
}

