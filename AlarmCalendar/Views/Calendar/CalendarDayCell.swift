//
//  CalendarDayCell.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI

struct CalendarDayCell: View {
    let day: Date
    let isCurrentMonth: Bool
    let isToday: Bool
    let isSelected: Bool
    let events: [RecurrenceInstance]
    let wakeUpTime: WakeUpTimeInstance?
    let onTap: () -> Void

    private let maxVisibleEvents = 3

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 2) {
                HStack(spacing: 2) {
                    Text(day.dayNumber)
                        .font(.system(size: 14, weight: isToday ? .bold : .regular))
                        .foregroundStyle(
                            isCurrentMonth ? .primary : .secondary
                        )
                    
                    Spacer(minLength: 0)
                    
                    if let wakeUpTime = wakeUpTime {
                        Text(wakeUpTime.time.timeString)
                            .font(.system(size: 10))
                            .foregroundStyle(.orange)
                    }
                }
                .frame(height: 20)

                VStack(spacing: 1) {
                    ForEach(0..<min(events.count, maxVisibleEvents), id: \.self) { index in
                        Text(events[index].title)
                            .font(.system(size: 10))
                            .foregroundStyle(.white)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .padding(1)
                            .frame(maxWidth: .infinity)
                            .background(Color(hex: events[index].colorHex))
                            .cornerRadius(2)
                    }

                    if events.count > maxVisibleEvents {
                        Text("...")
                            .font(.system(size: 10))
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                    }
                }
                
                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity,)
            .padding(3)
            .contentShape(Rectangle())
        }
        .frame(height: 90)
        .background(
            RoundedRectangle(cornerRadius: 0)
                .stroke(Color(.systemGray5), lineWidth: 0.5)
        )
        .buttonStyle(.plain)
    }
}
