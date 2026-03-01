import Foundation

struct GalleryItem: Identifiable, Hashable {
    let id: UUID
    let title: String
    let category: Category
    let imageName: String     // SF Symbol or asset name
    let description: String

    enum Category: String, CaseIterable, Identifiable {
        case interior = "Інтер'єр"
        case procedures = "Процедури"
        case results = "Результати"
        case team = "Команда"

        var id: String { rawValue }
    }
}

// MARK: - Sample Data
extension GalleryItem {
    static let samples: [GalleryItem] = [
        GalleryItem(id: UUID(), title: "Рецепція", category: .interior, imageName: "building.2.fill", description: "Простора та затишна зона очікування"),
        GalleryItem(id: UUID(), title: "Кабінет лазерної епіляції", category: .interior, imageName: "bed.double.fill", description: "Обладнання найновішого покоління"),
        GalleryItem(id: UUID(), title: "Масажний зал", category: .interior, imageName: "figure.mind.and.body", description: "Атмосфера спокою та релаксації"),
        GalleryItem(id: UUID(), title: "Процедура гідрофейсу", category: .procedures, imageName: "drop.fill", description: "Глибоке зволоження та очищення"),
        GalleryItem(id: UUID(), title: "Лазерна процедура", category: .procedures, imageName: "bolt.fill", description: "Сучасні лазерні технології"),
        GalleryItem(id: UUID(), title: "Масаж гарячими каменями", category: .procedures, imageName: "flame.fill", description: "Глибока релаксація м'язів"),
        GalleryItem(id: UUID(), title: "Результат до/після", category: .results, imageName: "arrow.left.arrow.right.circle.fill", description: "Видиме покращення після курсу"),
        GalleryItem(id: UUID(), title: "Омолодження шкіри", category: .results, imageName: "sparkles", description: "Ефект після 5 сеансів"),
        GalleryItem(id: UUID(), title: "Наш косметолог", category: .team, imageName: "person.fill.checkmark", description: "Сертифіковані спеціалісти"),
        GalleryItem(id: UUID(), title: "Команда MedSpa", category: .team, imageName: "person.3.fill", description: "Досвід понад 10 років"),
    ]
}
