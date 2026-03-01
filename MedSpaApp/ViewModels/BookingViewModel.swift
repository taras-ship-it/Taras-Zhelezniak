import Foundation
import Observation

@Observable
final class BookingViewModel {
    // Form fields
    var clientName: String = ""
    var clientPhone: String = ""
    var clientEmail: String = ""
    var selectedService: Service? = nil
    var selectedDate: Date = defaultDate()
    var notes: String = ""

    // State
    var appointments: [Appointment] = []
    var isSubmitting: Bool = false
    var submittedAppointment: Appointment? = nil
    var showConfirmation: Bool = false
    var validationError: String? = nil

    // Computed
    var dateRange: ClosedRange<Date> {
        let start = Calendar.current.date(byAdding: .day, value: 1, to: .now) ?? .now
        let end = Calendar.current.date(byAdding: .month, value: 3, to: start) ?? start
        return start...end
    }

    var isFormValid: Bool {
        !clientName.trimmingCharacters(in: .whitespaces).isEmpty &&
        clientPhone.count >= 10 &&
        selectedService != nil
    }

    func submit() {
        guard isFormValid else {
            if clientName.trimmingCharacters(in: .whitespaces).isEmpty {
                validationError = "Введіть ваше ім'я"
            } else if clientPhone.count < 10 {
                validationError = "Введіть коректний номер телефону"
            } else if selectedService == nil {
                validationError = "Виберіть послугу"
            }
            return
        }

        validationError = nil
        isSubmitting = true

        // Simulate network call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { [self] in
            let appointment = Appointment(
                clientName: clientName,
                clientPhone: clientPhone,
                clientEmail: clientEmail,
                service: selectedService!,
                date: selectedDate,
                notes: notes
            )
            appointments.append(appointment)
            submittedAppointment = appointment
            isSubmitting = false
            showConfirmation = true
        }
    }

    func reset() {
        clientName = ""
        clientPhone = ""
        clientEmail = ""
        selectedService = nil
        selectedDate = BookingViewModel.defaultDate()
        notes = ""
        validationError = nil
        submittedAppointment = nil
    }

    private static func defaultDate() -> Date {
        var components = DateComponents()
        components.hour = 10
        components.minute = 0
        let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: .now) ?? .now
        return Calendar.current.date(bySettingHour: 10, minute: 0, second: 0, of: tomorrow) ?? tomorrow
    }
}
