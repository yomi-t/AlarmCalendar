//
//  DateExtensions.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import Foundation

extension Date {
    var startOfMonth: Date {
        Calendar.current.date(
            from: Calendar.current.dateComponents([.year, .month], from: self)
        )!
    }

    var endOfMonth: Date {
        Calendar.current.date(
            byAdding: DateComponents(month: 1, day: -1),
            to: self.startOfMonth
        )!
    }

    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }

    var endOfDay: Date {
        Calendar.current.date(byAdding: DateComponents(day: 1, second: -1), to: self.startOfDay)!
    }

    func isSameDay(as other: Date) -> Bool {
        Calendar.current.isDate(self, inSameDayAs: other)
    }

    func isSameMonth(as other: Date) -> Bool {
        Calendar.current.isDate(self, equalTo: other, toGranularity: .month)
    }

    var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy年M月"
        return formatter.string(from: self)
    }

    var dayNumber: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        return formatter.string(from: self)
    }

    var timeString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: self)
    }

    var weekdayName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "E"
        formatter.locale = Locale(identifier: "ja_JP")
        return formatter.string(from: self)
    }
}

extension Calendar {
    func numberOfDaysInMonth(for date: Date) -> Int {
        range(of: .day, in: .month, for: date)?.count ?? 0
    }

    func firstWeekdayOfMonth(for date: Date) -> Int {
        let firstDay = date.startOfMonth
        return component(.weekday, from: firstDay)
    }

    func generateDaysInMonth(for date: Date) -> [Date] {
        let firstDay = date.startOfMonth
        let firstWeekday = firstWeekdayOfMonth(for: date)

        var days: [Date] = []

        for dayOffset in (2 - firstWeekday)..<(2 - firstWeekday + 42) {
            if let day = self.date(byAdding: .day, value: dayOffset, to: firstDay) {
                days.append(day)
            }
        }

        return days
    }
}
