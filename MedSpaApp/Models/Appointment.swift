import Foundation

struct Appointment: Identifiable, Codable {
    let id: UUID
    var clientName: String
    var clientPhone: String
    var clientEmail: String
    var service: Service
    var date: Date
    var notes: String
    var status: Status

    enum Status: String, Codable {
        case pending = "Очікує"
        case confirmed = "Підтверджено"
        case completed = "Завершено"
        case cancelled = "Скасовано"
    }

    init(
        id: UUID = UUID(),
        clientName: String,
        clientPhone: String,
        clientEmail: String,
        service: Service,
        date: Date,
        notes: String = "",
        status: Status = .pending
    ) {
        self.id = id
        self.clientName = clientName
        self.clientPhone = clientPhone
        self.clientEmail = clientEmail
        self.service = service
        self.date = date
        self.notes = notes
        self.status = status
    }

    var formattedDate: String {
        date.formatted(date: .long, time: .shortened)
    }
}
