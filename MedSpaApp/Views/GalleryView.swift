import SwiftUI

struct GalleryView: View {
    @Environment(GalleryViewModel.self) private var viewModel
    private let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Category filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        GalleryCategoryChip(
                            label: "Все",
                            isSelected: viewModel.selectedCategory == nil
                        ) {
                            viewModel.selectedCategory = nil
                        }
                        ForEach(GalleryItem.Category.allCases) { category in
                            GalleryCategoryChip(
                                label: category.rawValue,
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

                ScrollView {
                    LazyVGrid(columns: columns, spacing: 3) {
                        ForEach(viewModel.filteredItems) { item in
                            GalleryCell(item: item)
                                .onTapGesture {
                                    viewModel.selectedItem = item
                                }
                        }
                    }
                }
            }
            .navigationTitle("Галерея")
            .sheet(item: Bindable(viewModel).selectedItem) { item in
                GalleryDetailView(item: item)
            }
        }
    }
}

private struct GalleryCategoryChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.caption)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 14)
                .padding(.vertical, 7)
                .background(isSelected ? Color.teal : Color(.systemGray6), in: Capsule())
                .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
    }
}

private struct GalleryCell: View {
    let item: GalleryItem

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Placeholder gradient (replace with AsyncImage for real images)
            LinearGradient(
                colors: gradientColors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .aspectRatio(1, contentMode: .fill)

            Image(systemName: item.imageName)
                .font(.title2)
                .foregroundStyle(.white.opacity(0.6))
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            // Label overlay
            Text(item.title)
                .font(.caption2)
                .fontWeight(.medium)
                .foregroundStyle(.white)
                .lineLimit(1)
                .padding(6)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.black.opacity(0.35))
        }
        .clipped()
        .accessibilityLabel(item.title)
    }

    private var gradientColors: [Color] {
        switch item.category {
        case .interior:   return [.teal.opacity(0.6), .cyan.opacity(0.4)]
        case .procedures: return [.mint.opacity(0.7), .teal.opacity(0.5)]
        case .results:    return [.indigo.opacity(0.6), .purple.opacity(0.4)]
        case .team:       return [.orange.opacity(0.5), .pink.opacity(0.4)]
        }
    }
}

private struct GalleryDetailView: View {
    let item: GalleryItem
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                ZStack {
                    LinearGradient(
                        colors: [Color.teal.opacity(0.7), Color.mint.opacity(0.5)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    Image(systemName: item.imageName)
                        .font(.system(size: 80))
                        .foregroundStyle(.white.opacity(0.9))
                }
                .frame(maxWidth: .infinity)
                .frame(height: 280)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal)

                VStack(alignment: .leading, spacing: 8) {
                    Text(item.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    Text(item.category.rawValue)
                        .font(.subheadline)
                        .foregroundStyle(.teal)
                    Text(item.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top)
            .navigationTitle(item.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Закрити") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    GalleryView()
        .environment(GalleryViewModel())
}
