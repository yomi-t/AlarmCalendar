//
//  RecurrenceCalculator.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import Foundation

struct RecurrenceCalculator {
    static func generateInstances(
        for event: CalendarEvent,
        in dateRange: ClosedRange<Date>
    ) -> [RecurrenceInstance] {
        guard event.recurrenceType != .none else {
            if dateRange.contains(event.startDate) ||
               (event.startDate <= dateRange.upperBound && event.endDate >= dateRange.lowerBound) {
                return [RecurrenceInstance(
                    id: event.id,
                    originalEventId: event.id,
                    instanceDate: event.startDate,
                    instanceStartDate: event.startDate,
                    instanceEndDate: event.endDate,
                    title: event.title,
                    notes: event.notes,
                    categoryName: event.categoryName,
                    colorHex: event.colorHex
                )]
            }
            return []
        }

        var instances: [RecurrenceInstance] = []
        let calendar = Calendar.current
        let duration = event.endDate.timeIntervalSince(event.startDate)

        var currentDate = event.startDate
        let endLimit = event.recurrenceEndDate ?? dateRange.upperBound

        while currentDate <= min(endLimit, dateRange.upperBound) {
            // 除外日リストに含まれていないかチェック
            let isExcluded = event.excludedDates.contains { excludedDate in
                calendar.isDate(currentDate, inSameDayAs: excludedDate)
            }

            if !isExcluded &&
               (dateRange.contains(currentDate) ||
                (currentDate <= dateRange.upperBound &&
                 currentDate.addingTimeInterval(duration) >= dateRange.lowerBound)) {
                let instance = RecurrenceInstance(
                    id: UUID(),
                    originalEventId: event.id,
                    instanceDate: currentDate,
                    instanceStartDate: currentDate,
                    instanceEndDate: currentDate.addingTimeInterval(duration),
                    title: event.title,
                    notes: event.notes,
                    categoryName: event.categoryName,
                    colorHex: event.colorHex
                )
                instances.append(instance)
            }

            switch event.recurrenceType {
            case .daily:
                currentDate = calendar.date(
                    byAdding: .day,
                    value: event.recurrenceInterval,
                    to: currentDate
                ) ?? currentDate
            case .weekly:
                currentDate = calendar.date(
                    byAdding: .weekOfYear,
                    value: event.recurrenceInterval,
                    to: currentDate
                ) ?? currentDate
            case .monthly:
                currentDate = calendar.date(
                    byAdding: .month,
                    value: event.recurrenceInterval,
                    to: currentDate
                ) ?? currentDate
            case .yearly:
                currentDate = calendar.date(
                    byAdding: .year,
                    value: event.recurrenceInterval,
                    to: currentDate
                ) ?? currentDate
            case .none:
                break
            }

            if currentDate > endLimit {
                break
            }
        }

        return instances
    }

    static func generateInstancesForDay(
        for event: CalendarEvent,
        on day: Date
    ) -> [RecurrenceInstance] {
        let startOfDay = day.startOfDay
        let endOfDay = day.endOfDay
        return generateInstances(for: event, in: startOfDay...endOfDay)
    }

    static func generateInstancesForMonth(
        for event: CalendarEvent,
        in month: Date
    ) -> [RecurrenceInstance] {
        let startOfMonth = month.startOfMonth
        let endOfMonth = month.endOfMonth
        return generateInstances(for: event, in: startOfMonth...endOfMonth)
    }

    // MARK: - WakeUpTime (No Recurrence)

    static func generateWakeUpTimeInstancesForDay(
        for wakeUpTime: WakeUpTime,
        on day: Date
    ) -> [WakeUpTimeInstance] {
        let calendar = Calendar.current

        if calendar.isDate(wakeUpTime.date, inSameDayAs: day) {
            return [WakeUpTimeInstance(
                id: wakeUpTime.id,
                originalWakeUpTimeId: wakeUpTime.id,
                instanceDate: wakeUpTime.date,
                time: wakeUpTime.time
            )]
        }

        return []
    }
}
