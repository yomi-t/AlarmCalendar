//
//  DayEventsModalView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI
import SwiftData

struct DayEventsModalView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query private var allEvents: [CalendarEvent]
    @Query private var allWakeUpTimes: [WakeUpTime]

    let selectedDate: Date
    @State private var showingEventForm = false
    @State private var showingWakeUpTimeForm = false
    @State private var editingEvent: CalendarEvent?
    @State private var showingDeleteConfirmation = false
    @State private var instanceToDelete: RecurrenceInstance?

    private var wakeUpTime: WakeUpTimeInstance? {
        let calendar = Calendar.current

        // この日の起床時間を探す
        guard let wakeUpTime = allWakeUpTimes.first(where: { wakeUpTime in
            calendar.isDate(wakeUpTime.date, inSameDayAs: selectedDate)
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

    private var existingWakeUpTime: WakeUpTime? {
        let calendar = Calendar.current
        return allWakeUpTimes.first { wakeUpTime in
            calendar.isDate(wakeUpTime.date, inSameDayAs: selectedDate)
        }
    }

    private var dayEvents: [RecurrenceInstance] {
        var instances: [RecurrenceInstance] = []

        for event in allEvents {
            let eventInstances = RecurrenceCalculator.generateInstancesForDay(
                for: event,
                on: selectedDate
            )
            instances.append(contentsOf: eventInstances)
        }

        return instances.sorted { $0.instanceStartDate < $1.instanceStartDate }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button {
                        showingWakeUpTimeForm = true
                    } label: {
                        HStack {
                            Image(systemName: "alarm")
                                .foregroundStyle(.orange)
                            Text("起床時間")
                            Spacer()
                            if let wakeUpTime = wakeUpTime {
                                Text(wakeUpTime.time.timeString)
                                    .foregroundStyle(.secondary)
                            } else {
                                Text("未設定")
                                    .foregroundStyle(.secondary)
                            }
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .buttonStyle(.plain)
                }

                if !dayEvents.isEmpty {
                    Section("イベント") {
                        ForEach(dayEvents) { instance in
                            Button {
                                if let originalEvent = allEvents.first(where: { $0.id == instance.originalEventId }) {
                                    editingEvent = originalEvent
                                    showingEventForm = true
                                }
                            } label: {
                                EventRowView(instance: instance)
                            }
                            .buttonStyle(.plain)
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive) {
                                    if let event = allEvents.first(where: { $0.id == instance.originalEventId }),
                                       event.recurrenceType != .none {
                                        instanceToDelete = instance
                                        showingDeleteConfirmation = true
                                    } else {
                                        deleteEvent(with: instance.originalEventId)
                                    }
                                } label: {
                                    Label("削除", systemImage: "trash")
                                }
                            }
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("\(selectedDate.monthYearString)\(selectedDate.dayNumber)日 (\(selectedDate.weekdayName))")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("閉じる") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .primaryAction) {
                    Button {
                        editingEvent = nil
                        showingEventForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingEventForm) {
                EventFormView(event: editingEvent, initialDate: selectedDate)
            }
            .sheet(isPresented: $showingWakeUpTimeForm) {
                WakeUpTimeFormView(date: selectedDate, existingWakeUpTime: existingWakeUpTime)
            }
            .confirmationDialog(
                "繰り返しイベントの削除",
                isPresented: $showingDeleteConfirmation,
                titleVisibility: .visible
            ) {
                Button("この予定のみを削除", role: .destructive) {
                    if let instance = instanceToDelete {
                        deleteThisInstanceOnly(instance)
                    }
                }
                Button("すべての予定を削除", role: .destructive) {
                    if let instance = instanceToDelete {
                        deleteAllInstances(instance)
                    }
                }
                Button("この予定以降をすべて削除", role: .destructive) {
                    if let instance = instanceToDelete {
                        deleteThisAndFutureInstances(instance)
                    }
                }
                Button("キャンセル", role: .cancel) {}
            } message: {
                Text("繰り返しイベントの削除方法を選択してください")
            }
        }
    }

    private func deleteEvent(with id: UUID) {
        if let event = allEvents.first(where: { $0.id == id }) {
            modelContext.delete(event)
            try? modelContext.save()
        }
    }

    private func deleteThisInstanceOnly(_ instance: RecurrenceInstance) {
        if let event = allEvents.first(where: { $0.id == instance.originalEventId }) {
            // 除外日リストに追加
            event.excludedDates.append(instance.instanceDate.startOfDay)
            event.updatedAt = Date()
            try? modelContext.save()
        }
    }

    private func deleteAllInstances(_ instance: RecurrenceInstance) {
        if let event = allEvents.first(where: { $0.id == instance.originalEventId }) {
            modelContext.delete(event)
            try? modelContext.save()
        }
    }

    private func deleteThisAndFutureInstances(_ instance: RecurrenceInstance) {
        if let event = allEvents.first(where: { $0.id == instance.originalEventId }) {
            // インスタンスの日付の前日を繰り返し終了日に設定
            let calendar = Calendar.current
            if let dayBefore = calendar.date(byAdding: .day, value: -1, to: instance.instanceDate.startOfDay) {
                event.recurrenceEndDate = dayBefore.endOfDay
                event.updatedAt = Date()
                try? modelContext.save()
            }
        }
    }
}
