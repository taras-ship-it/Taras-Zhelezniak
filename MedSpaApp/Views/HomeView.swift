import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    // Hero banner
                    ZStack(alignment: .bottomLeading) {
                        LinearGradient(
                            colors: [Color.teal.opacity(0.8), Color.mint.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 260)

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Відчуйте красу\nта здоров'я")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                            Text("Преміум медичний spa-салон")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.9))
                        }
                        .padding(24)
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding(.horizontal)
                    .padding(.top)

                    // Quick stats
                    HStack(spacing: 12) {
                        StatCard(value: "10+", label: "Років досвіду")
                        StatCard(value: "5000+", label: "Задоволених клієнтів")
                        StatCard(value: "17", label: "Процедур")
                    }
                    .padding()

                    // Features
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Чому обирають нас")
                            .font(.headline)
                            .padding(.horizontal)

                        FeatureRow(icon: "checkmark.seal.fill", color: .teal, title: "Сертифіковані лікарі", subtitle: "Вища медична освіта та постійне навчання")
                        FeatureRow(icon: "bolt.fill", color: .orange, title: "Сучасне обладнання", subtitle: "Апаратура провідних світових виробників")
                        FeatureRow(icon: "shield.fill", color: .green, title: "Безпека та стерильність", subtitle: "Суворе дотримання медичних стандартів")
                        FeatureRow(icon: "calendar.badge.clock", color: .purple, title: "Зручний запис", subtitle: "Онлайн-запис у будь-який зручний час")
                    }
                    .padding(.bottom, 24)
                }
            }
            .navigationTitle("MedSpa")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

private struct StatCard: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.teal)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(12)
        .background(.teal.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))
    }
}

private struct FeatureRow: View {
    let icon: String
    let color: Color
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(color)
                .frame(width: 40)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.horizontal)
        .padding(.vertical, 6)
    }
}

#Preview {
    HomeView()
}
