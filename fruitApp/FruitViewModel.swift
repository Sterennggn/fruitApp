import SwiftUI

class FruitViewModel: ObservableObject {
    @Published var fruits: [Fruit] = []

    init() {
        loadFruits()
    }

    private func loadFruits() {
        guard
            let url = Bundle.main.url(forResource: "FruitsInfo", withExtension: "plist"),
            let data = try? Data(contentsOf: url),
            let plist = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any],
            let array = plist["Fruits"] as? [[String: Any]]
        else { return }

        fruits = array.compactMap { dict in
            guard
                let title       = dict["title"] as? String,
                let headline    = dict["headline"] as? String,
                let image       = dict["image"] as? String,
                let description = dict["description"] as? String,
                let nutrition   = dict["nutrition"] as? [String],
                let colorNames  = dict["gradientColors"] as? [String]
            else { return nil }

            let colors = colorNames.map { Color($0) }
            return Fruit(
                title: title,
                headline: headline,
                image: image,
                gradientColors: colors,
                description: description,
                nutrition: nutrition
            )
        }
    }
}
