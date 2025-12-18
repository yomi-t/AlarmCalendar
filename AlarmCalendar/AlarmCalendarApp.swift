//
//  AlarmCalendarApp.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI
import SwiftData

@main
struct AlarmCalendarApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [CalendarEvent.self, WakeUpTime.self])
    }
}
