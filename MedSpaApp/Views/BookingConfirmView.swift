import SwiftUI

struct BookingConfirmView: View {
    let appointment: Appointment
    let onDone: () -> Void

    @State private var appeared = false

    var body: some View {
        VStack(spacing: 28) {
            Spacer()

            // Animated checkmark
            ZStack {
                Circle()
                    .fill(Color.teal.opacity(0.1))
                    .frame(width: 120, height: 120)
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.teal)
                    .scaleEffect(appeared ? 1 : 0.3)
                    .animation(.spring(response: 0.5, dampingFraction: 0.6), value: appeared)
            }

            VStack(spacing: 8) {
                Text("Запис підтверджено!")
                    .font(.title2)
                    .fontWeight(.bold)
                Text("Ми надішлемо нагадування перед процедурою")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }

            // Appointment summary
            VStack(spacing: 0) {
                SummaryRow(label: "Клієнт", value: appointment.clientName, icon: "person.fill")
                Divider().padding(.leading, 44)
                SummaryRow(label: "Послуга", value: appointment.service.name, icon: "sparkles")
                Divider().padding(.leading, 44)
                SummaryRow(label: "Дата", value: appointment.formattedDate, icon: "calendar")
                Divider().padding(.leading, 44)
                SummaryRow(label: "Вартість", value: appointment.service.formattedPrice, icon: "hryvniasign.circle.fill")
            }
            .background(Color(.systemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
            .padding(.horizontal)

            Spacer()

            Button(action: onDone) {
                Text("Готово")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.teal, in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.white)
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .onAppear { appeared = true }
    }
}

private struct SummaryRow: View {
    let label: String
    let value: String
    let icon: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.teal)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 1) {
                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

#Preview {
    BookingConfirmView(
        appointment: Appointment(
            clientName: "Олена Петренко",
            clientPhone: "+380671234567",
            clientEmail: "olena@example.com",
            service: Service.samples[0],
            date: Date()
        ),
        onDone: {}
    )
}
