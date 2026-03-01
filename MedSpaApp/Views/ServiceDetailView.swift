import SwiftUI

struct ServiceDetailView: View {
    let service: Service
    @Environment(BookingViewModel.self) private var bookingVM
    @State private var showBooking = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Hero
                ZStack {
                    LinearGradient(
                        colors: [Color.teal.opacity(0.7), Color.mint.opacity(0.5)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    Image(systemName: service.iconName)
                        .font(.system(size: 70))
                        .foregroundStyle(.white.opacity(0.9))
                }
                .frame(maxWidth: .infinity)
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal)

                // Info cards
                HStack(spacing: 12) {
                    InfoBadge(icon: "clock.fill", label: "Тривалість", value: service.formattedDuration)
                    InfoBadge(icon: "hryvniasign.circle.fill", label: "Вартість", value: service.formattedPrice)
                    InfoBadge(icon: service.category.iconName, label: "Категорія", value: service.category.rawValue)
                }
                .padding(.horizontal)

                // Description
                VStack(alignment: .leading, spacing: 8) {
                    Text("Про процедуру")
                        .font(.headline)
                    Text(service.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal)

                // Indications
                VStack(alignment: .leading, spacing: 8) {
                    Text("Показання")
                        .font(.headline)
                    VStack(alignment: .leading, spacing: 6) {
                        BulletPoint(text: "Бажання покращити стан шкіри")
                        BulletPoint(text: "Профілактика вікових змін")
                        BulletPoint(text: "Корекція наявних недоліків")
                        BulletPoint(text: "Загальне відновлення та релаксація")
                    }
                }
                .padding(.horizontal)

                Spacer(minLength: 100)
            }
            .padding(.top)
        }
        .navigationTitle(service.name)
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            Button {
                bookingVM.selectedService = service
                showBooking = true
            } label: {
                Label("Записатися", systemImage: "calendar.badge.plus")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.teal, in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.white)
            }
            .padding()
            .background(.regularMaterial)
        }
        .sheet(isPresented: $showBooking) {
            BookingView()
                .environment(bookingVM)
        }
    }
}

private struct InfoBadge: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundStyle(.teal)
            Text(value)
                .font(.subheadline)
                .fontWeight(.semibold)
            Text(label)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(10)
        .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 12))
    }
}

private struct BulletPoint: View {
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.teal)
                .font(.subheadline)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    NavigationStack {
        ServiceDetailView(service: Service.samples[0])
            .environment(BookingViewModel())
    }
}
