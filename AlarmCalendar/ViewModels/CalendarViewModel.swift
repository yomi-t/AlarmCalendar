//
//  CalendarViewModel.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import Foundation
import SwiftData

@Observable
class CalendarViewModel {
    var currentMonth: Date = Date()
    var selectedDate: Date = Date()

    func generateMonthDays() -> [Date] {
        Calendar.current.generateDaysInMonth(for: currentMonth)
    }

    func moveToNextMonth() {
        if let nextMonth = Calendar.current.date(byAdding: .month, value: 1, to: currentMonth) {
            currentMonth = nextMonth
        }
    }

    func moveToPreviousMonth() {
        if let previousMonth = Calendar.current.date(byAdding: .month, value: -1, to: currentMonth) {
            currentMonth = previousMonth
        }
    }

    func moveToToday() {
        currentMonth = Date()
        selectedDate = Date()
    }

    func eventCount(for day: Date, events: [CalendarEvent]) -> Int {
        var count = 0

        for event in events {
            let instances = RecurrenceCalculator.generateInstancesForDay(for: event, on: day)
            count += instances.count
        }

        return count
    }
}
