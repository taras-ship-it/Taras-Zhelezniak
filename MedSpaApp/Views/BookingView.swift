import SwiftUI

struct BookingView: View {
    @Environment(BookingViewModel.self) private var viewModel
    @Environment(ServicesViewModel.self) private var servicesVM
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        @Bindable var vm = viewModel

        NavigationStack {
            Form {
                // Personal info section
                Section {
                    TextField("Ім'я та прізвище", text: $vm.clientName)
                        .textContentType(.name)
                    TextField("Номер телефону", text: $vm.clientPhone)
                        .textContentType(.telephoneNumber)
                        .keyboardType(.phonePad)
                    TextField("Email (необов'язково)", text: $vm.clientEmail)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                } header: {
                    Label("Ваші дані", systemImage: "person.fill")
                }

                // Service selection
                Section {
                    Picker("Послуга", selection: $vm.selectedService) {
                        Text("Оберіть послугу").tag(Optional<Service>.none)
                        ForEach(Service.Category.allCases) { category in
                            Section(category.rawValue) {
                                ForEach(servicesVM.services(for: category)) { service in
                                    Text(service.name)
                                        .tag(Optional(service))
                                }
                            }
                        }
                    }

                    if let service = viewModel.selectedService {
                        HStack {
                            Label(service.formattedDuration, systemImage: "clock")
                            Spacer()
                            Text(service.formattedPrice)
                                .foregroundStyle(.teal)
                                .fontWeight(.semibold)
                        }
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                } header: {
                    Label("Послуга", systemImage: "list.bullet.rectangle")
                }

                // Date & time
                Section {
                    DatePicker(
                        "Дата та час",
                        selection: $vm.selectedDate,
                        in: viewModel.dateRange,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                    .environment(\.locale, Locale(identifier: "uk_UA"))
                } header: {
                    Label("Дата та час", systemImage: "calendar")
                }

                // Notes
                Section {
                    TextField("Побажання або коментарі", text: $vm.notes, axis: .vertical)
                        .lineLimit(3...6)
                } header: {
                    Label("Примітки", systemImage: "note.text")
                }

                // Validation error
                if let error = viewModel.validationError {
                    Section {
                        Label(error, systemImage: "exclamationmark.triangle.fill")
                            .foregroundStyle(.red)
                            .font(.subheadline)
                    }
                }

                // Submit button
                Section {
                    Button {
                        viewModel.submit()
                    } label: {
                        if viewModel.isSubmitting {
                            HStack {
                                Spacer()
                                ProgressView()
                                    .tint(.white)
                                Text("Надсилання...")
                                    .foregroundStyle(.white)
                                Spacer()
                            }
                        } else {
                            Label("Підтвердити запис", systemImage: "calendar.badge.checkmark")
                                .frame(maxWidth: .infinity)
                                .foregroundStyle(.white)
                        }
                    }
                    .listRowBackground(Color.teal)
                    .disabled(viewModel.isSubmitting)
                }
            }
            .navigationTitle("Онлайн-запис")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $vm.showConfirmation) {
                if let appointment = viewModel.submittedAppointment {
                    BookingConfirmView(appointment: appointment) {
                        viewModel.reset()
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    BookingView()
        .environment(BookingViewModel())
        .environment(ServicesViewModel())
}
