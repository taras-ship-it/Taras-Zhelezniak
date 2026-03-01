import Foundation
import Observation

@Observable
final class ServicesViewModel {
    var services: [Service] = Service.samples
    var selectedCategory: Service.Category? = nil
    var searchText: String = ""

    var filteredServices: [Service] {
        services.filter { service in
            let matchesCategory = selectedCategory == nil || service.category == selectedCategory
            let matchesSearch = searchText.isEmpty ||
                service.name.localizedCaseInsensitiveContains(searchText) ||
                service.description.localizedCaseInsensitiveContains(searchText)
            return matchesCategory && matchesSearch
        }
    }

    var groupedServices: [Service.Category: [Service]] {
        Dictionary(grouping: filteredServices, by: \.category)
    }

    func services(for category: Service.Category) -> [Service] {
        filteredServices.filter { $0.category == category }
    }
}
