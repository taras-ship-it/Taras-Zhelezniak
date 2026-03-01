import SwiftUI

struct ServicesView: View {
    @Environment(ServicesViewModel.self) private var viewModel
    @Environment(BookingViewModel.self) private var bookingVM
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 0) {
                // Category filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        CategoryChip(
                            label: "Усі",
                            icon: "square.grid.2x2.fill",
                            isSelected: viewModel.selectedCategory == nil
                        ) {
                            viewModel.selectedCategory = nil
                        }
                        ForEach(Service.Category.allCases) { category in
                            CategoryChip(
                                label: category.rawValue,
                                icon: category.iconName,
                                isSelected: viewModel.selectedCategory == category
                            ) {
                                viewModel.selectedCategory = category
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                }

                Divider()

                if viewModel.filteredServices.isEmpty {
                    ContentUnavailableView.search(text: viewModel.searchText)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List(viewModel.filteredServices) { service in
                        NavigationLink(value: service) {
                            ServiceRowView(service: service)
                        }
                        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Послуги")
            .searchable(text: Bindable(viewModel).searchText, prompt: "Пошук послуги")
            .navigationDestination(for: Service.self) { service in
                ServiceDetailView(service: service)
                    .environment(bookingVM)
            }
        }
    }
}

private struct CategoryChip: View {
    let label: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(label, systemImage: icon)
                .font(.caption)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(isSelected ? Color.teal : Color(.systemGray6), in: Capsule())
                .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

struct ServiceRowView: View {
    let service: Service

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: service.iconName)
                .font(.title3)
                .foregroundStyle(.white)
                .frame(width: 44, height: 44)
                .background(Color.teal.gradient, in: RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 3) {
                Text(service.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(service.category.rawValue)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                HStack(spacing: 8) {
                    Label(service.formattedDuration, systemImage: "clock")
                    Label(service.formattedPrice, systemImage: "hryvniasign.circle")
                }
                .font(.caption2)
                .foregroundStyle(.teal)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ServicesView()
        .environment(ServicesViewModel())
        .environment(BookingViewModel())
}
