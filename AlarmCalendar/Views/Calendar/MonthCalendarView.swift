//
//  MonthCalendarView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI
import SwiftData

struct MonthCalendarView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var allEvents: [CalendarEvent]
    @Query private var allWakeUpTimes: [WakeUpTime]

    @Binding var selectedDate: Date

    @State private var viewModel = CalendarViewModel()
    @State private var showingEventForm = false
    @State private var showingDayEventsModal = false
    @State private var currentMonthOffset = 0

    private var displayMonth: Date {
        Calendar.current.date(byAdding: .month, value: currentMonthOffset, to: Date().startOfMonth) ?? Date()
    }

    private func monthEvents(for month: Date) -> [CalendarEvent] {
        allEvents.filter { event in
            let monthStart = month.startOfMonth
            let monthEnd = month.endOfMonth

            if event.recurrenceType == .none {
                return event.startDate >= monthStart && event.startDate <= monthEnd
            } else {
                let instances = RecurrenceCalculator.generateInstancesForMonth(
                    for: event,
                    in: month
                )
                return !instances.isEmpty
            }
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                CalendarHeaderView(
                    currentMonth: displayMonth,
                    onPrevious: {
                        withAnimation {
                            currentMonthOffset -= 1
                        }
                    },
                    onNext: {
                        withAnimation {
                            currentMonthOffset += 1
                        }
                    },
                    onToday: {
                        withAnimation {
                            currentMonthOffset = 0
                            selectedDate = Date()
                        }
                    }
                )

                TabView(selection: $currentMonthOffset) {
                    ForEach(-12...12, id: \.self) { offset in
                        let month = Calendar.current.date(byAdding: .month, value: offset, to: Date().startOfMonth) ?? Date()
                        CalendarGridView(
                            days: Calendar.current.generateDaysInMonth(for: month),
                            currentMonth: month,
                            selectedDate: $selectedDate,
                            events: monthEvents(for: month),
                            wakeUpTimes: allWakeUpTimes,
                            viewModel: viewModel,
                            onDayTap: { day in
                                showingDayEventsModal = true
                            }
                        )
                        .tag(offset)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
            }
            .navigationTitle("カレンダー")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingEventForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingEventForm) {
                EventFormView(initialDate: selectedDate)
            }
            .sheet(isPresented: $showingDayEventsModal) {
                DayEventsModalView(selectedDate: selectedDate)
            }
            .onChange(of: selectedDate) { oldValue, newValue in
                let calendar = Calendar.current
                let components1 = calendar.dateComponents([.year, .month], from: Date().startOfMonth)
                let components2 = calendar.dateComponents([.year, .month], from: newValue)

                let baseDate = calendar.date(from: components1)!
                let targetDate = calendar.date(from: components2)!

                let offset = calendar.dateComponents([.month], from: baseDate, to: targetDate).month ?? 0

                if offset != currentMonthOffset {
                    withAnimation {
                        currentMonthOffset = offset
                    }
                }
            }
        }
    }
}
