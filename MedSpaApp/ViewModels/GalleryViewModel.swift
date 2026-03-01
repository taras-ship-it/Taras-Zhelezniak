import Foundation
import Observation

@Observable
final class GalleryViewModel {
    var items: [GalleryItem] = GalleryItem.samples
    var selectedCategory: GalleryItem.Category? = nil
    var selectedItem: GalleryItem? = nil

    var filteredItems: [GalleryItem] {
        guard let category = selectedCategory else { return items }
        return items.filter { $0.category == category }
    }
}
