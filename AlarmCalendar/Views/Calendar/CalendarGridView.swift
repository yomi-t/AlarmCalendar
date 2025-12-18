//
//  CalendarGridView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI

struct CalendarGridView: View {
    let days: [Date]
    let currentMonth: Date
    @Binding var selectedDate: Date
    let events: [CalendarEvent]
    let wakeUpTimes: [WakeUpTime]
    let viewModel: CalendarViewModel
    let onDayTap: (Date) -> Void

    private let weekdaySymbols = ["日", "月", "火", "水", "木", "金", "土"]
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 7)

    var body: some View {
        VStack(spacing: 0) {
            LazyVGrid(columns: columns, spacing: 0) {
                ForEach(weekdaySymbols, id: \.self) { symbol in
                    Text(symbol)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.secondary)
                        .frame(height: 30)
                }
            }

            Divider()

            LazyVGrid(columns: columns, spacing: 0) {
                ForEach(days, id: \.self) { day in
                    CalendarDayCell(
                        day: day,
                        isCurrentMonth: day.isSameMonth(as: currentMonth),
                        isToday: day.isSameDay(as: Date()),
                        isSelected: day.isSameDay(as: selectedDate),
                        events: dayEvents(for: day),
                        wakeUpTime: wakeUpTime(for: day),
                        onTap: {
                            selectedDate = day
                            onDayTap(day)
                        }
                    )
                }
            }
        }
    }

    private func dayEvents(for day: Date) -> [RecurrenceInstance] {
        var instances: [RecurrenceInstance] = []

        for event in events {
            let eventInstances = RecurrenceCalculator.generateInstancesForDay(
                for: event,
                on: day
            )
            instances.append(contentsOf: eventInstances)
        }

        return instances.sorted { $0.instanceStartDate < $1.instanceStartDate }
    }

    private func wakeUpTime(for day: Date) -> WakeUpTimeInstance? {
        let calendar = Calendar.current

        // この日の起床時間を探す
        guard let wakeUpTime = wakeUpTimes.first(where: { wakeUpTime in
            calendar.isDate(wakeUpTime.date, inSameDayAs: day)
        }) else {
            return nil
        }

        return WakeUpTimeInstance(
            id: wakeUpTime.id,
            originalWakeUpTimeId: wakeUpTime.id,
            instanceDate: wakeUpTime.date,
            time: wakeUpTime.time
        )
    }
}
