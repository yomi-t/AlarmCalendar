import AlarmKit
import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var selectedDate = Date()

    var body: some View {
        MonthCalendarView(selectedDate: $selectedDate)
            .onAppear {
                AlarmManager.shared.checkAuthorization()
            }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [CalendarEvent.self])
}
