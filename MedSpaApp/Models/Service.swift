import Foundation

struct Service: Identifiable, Hashable, Codable {
    let id: UUID
    let name: String
    let description: String
    let durationMinutes: Int
    let price: Double
    let category: Category
    let iconName: String

    enum Category: String, CaseIterable, Codable, Identifiable {
        case facial = "Обличчя"
        case body = "Тіло"
        case massage = "Масаж"
        case laser = "Лазер"
        case injection = "Ін'єкції"

        var id: String { rawValue }

        var iconName: String {
            switch self {
            case .facial:    return "sparkles"
            case .body:      return "figure.arms.open"
            case .massage:   return "hands.and.sparkles.fill"
            case .laser:     return "laser.burst"
            case .injection: return "syringe.fill"
            }
        }
    }

    var formattedPrice: String {
        String(format: "%.0f грн", price)
    }

    var formattedDuration: String {
        durationMinutes >= 60
            ? "\(durationMinutes / 60) год \(durationMinutes % 60 > 0 ? "\(durationMinutes % 60) хв" : "")"
            : "\(durationMinutes) хв"
    }
}

// MARK: - Sample Data
extension Service {
    static let samples: [Service] = [
        // Facial
        Service(id: UUID(), name: "Гідрофейс", description: "Глибоке очищення, зволоження та відновлення шкіри обличчя за допомогою гідродермабразії.", durationMinutes: 60, price: 1400, category: .facial, iconName: "drop.fill"),
        Service(id: UUID(), name: "Хімічний пілінг", description: "Відлущення та оновлення шкіри з використанням кислотних сумішей різних концентрацій.", durationMinutes: 45, price: 900, category: .facial, iconName: "sparkle"),
        Service(id: UUID(), name: "Мікродермабразія", description: "Механічне шліфування шкіри для усунення рубців, пігментації та зморшок.", durationMinutes: 50, price: 1100, category: .facial, iconName: "wand.and.sparkles"),
        Service(id: UUID(), name: "LED-терапія обличчя", description: "Фотобіомодуляція для боротьби з акне, зворотного старіння та запалення.", durationMinutes: 30, price: 600, category: .facial, iconName: "sun.max.fill"),

        // Body
        Service(id: UUID(), name: "Обгортання тіла", description: "Детокс та зволожуюче обгортання з морськими водоростями та мінералами Мертвого моря.", durationMinutes: 75, price: 1600, category: .body, iconName: "leaf.fill"),
        Service(id: UUID(), name: "Кавіна терапія тіла", description: "Антицелюлітний апаратний масаж з RF-ліфтингом для моделювання силуету.", durationMinutes: 60, price: 1800, category: .body, iconName: "waveform.path"),
        Service(id: UUID(), name: "Скраб тіла", description: "Ексфоліюючий скраб з натуральними компонентами для гладкості та сяяння шкіри.", durationMinutes: 45, price: 800, category: .body, iconName: "circle.hexagongrid.fill"),

        // Massage
        Service(id: UUID(), name: "Класичний масаж", description: "Розслаблюючий масаж всього тіла для зняття напруги та покращення кровообігу.", durationMinutes: 60, price: 900, category: .massage, iconName: "figure.mind.and.body"),
        Service(id: UUID(), name: "Гарячими каменями", description: "Масаж із застосуванням базальтових каменів для глибокого розслаблення м'язів.", durationMinutes: 90, price: 1400, category: .massage, iconName: "flame.fill"),
        Service(id: UUID(), name: "Лімфодренажний масаж", description: "Апаратна пресотерапія та ручний масаж для виведення токсинів та набряків.", durationMinutes: 60, price: 1200, category: .massage, iconName: "drop.degreesign.fill"),
        Service(id: UUID(), name: "Масаж обличчя", description: "Ліфтинговий бuccal-масаж для чіткості овалу та природного підйому контурів.", durationMinutes: 60, price: 1500, category: .massage, iconName: "face.smiling"),

        // Laser
        Service(id: UUID(), name: "Лазерна епіляція", description: "Видалення небажаного волосся діодним лазером для будь-якого типу шкіри.", durationMinutes: 30, price: 700, category: .laser, iconName: "bolt.fill"),
        Service(id: UUID(), name: "Лазерне омолодження", description: "Фракційний лазер для стимуляції колагену та усунення ознак старіння шкіри.", durationMinutes: 60, price: 2500, category: .laser, iconName: "sparkles.rectangle.stack.fill"),
        Service(id: UUID(), name: "Лікування пігментації", description: "Цілеспрямована лазерна корекція пігментних плям, веснянок та пост-акне.", durationMinutes: 45, price: 1800, category: .laser, iconName: "circle.dotted"),

        // Injection
        Service(id: UUID(), name: "Ботулінотерапія", description: "Ін'єкції ботулотоксину для корекції динамічних зморшок чола, міжбрів'я та очей.", durationMinutes: 30, price: 3500, category: .injection, iconName: "syringe"),
        Service(id: UUID(), name: "Філери гіалуронової кислоти", description: "Об'ємна корекція губ, щік, носогубних складок та контурів обличчя.", durationMinutes: 45, price: 4500, category: .injection, iconName: "drop.halffull"),
        Service(id: UUID(), name: "Мезотерапія", description: "Коктейлі з вітамінів, амінокислот та гіалуронової кислоти для відновлення шкіри.", durationMinutes: 40, price: 1800, category: .injection, iconName: "cross.vial.fill"),
    ]
}
