import SwiftUI

struct ContentView: View {
    @State private var servicesVM = ServicesViewModel()
    @State private var bookingVM = BookingViewModel()
    @State private var galleryVM = GalleryViewModel()

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Головна", systemImage: "house.fill")
                }

            ServicesView()
                .environment(servicesVM)
                .environment(bookingVM)
                .tabItem {
                    Label("Послуги", systemImage: "list.bullet.rectangle.portrait.fill")
                }

            BookingView()
                .environment(bookingVM)
                .environment(servicesVM)
                .tabItem {
                    Label("Запис", systemImage: "calendar.badge.plus")
                }

            GalleryView()
                .environment(galleryVM)
                .tabItem {
                    Label("Галерея", systemImage: "photo.on.rectangle.angled")
                }
        }
        .tint(.teal)
    }
}

#Preview {
    ContentView()
}
