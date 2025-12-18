//
//  WakeUpTimeFormView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI
import SwiftData
import AlarmKit

struct WakeUpTimeFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query private var allWakeUpTimes: [WakeUpTime]

    let date: Date
    let existingWakeUpTime: WakeUpTime?

    @State private var selectedTime: Date
    @State private var showingOverwriteConfirmation = false

    init(date: Date, existingWakeUpTime: WakeUpTime?) {
        self.date = date
        self.existingWakeUpTime = existingWakeUpTime

        if let existing = existingWakeUpTime {
            _selectedTime = State(initialValue: existing.time)
        } else {
            let calendar = Calendar.current
            let components = DateComponents(hour: 7, minute: 0)
            _selectedTime = State(initialValue: calendar.date(from: components) ?? Date())
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    DatePicker(
                        "起床時間",
                        selection: $selectedTime,
                        displayedComponents: [.hourAndMinute]
                    )
                    .datePickerStyle(.wheel)
                }

                if existingWakeUpTime != nil {
                    Section {
                        Button(role: .destructive) {
                            Task {
                                await deleteWakeUpTime()
                                dismiss()
                            }
                        } label: {
                            HStack {
                                Spacer()
                                Text("起床時間を削除")
                                Spacer()
                            }
                        }
                    }
                }
            }
            .navigationTitle("起床時間設定")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("キャンセル") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        checkConflictAndSave()
                    }
                }
            }
            .confirmationDialog(
                "既存の起床時間と重複しています",
                isPresented: $showingOverwriteConfirmation,
                titleVisibility: .visible
            ) {
                Button("上書きする", role: .destructive) {
                    Task {
                        await saveWakeUpTime(overwriteExisting: true)
                        dismiss()
                    }
                }
                Button("キャンセル", role: .cancel) {}
            } message: {
                Text("この日には既に起床時間が設定されています。上書きしますか？")
            }
        }
    }

    private func checkConflictAndSave() {
        let calendar = Calendar.current

        // この日に既存の起床時間があるかチェック
        let conflict = allWakeUpTimes.first { wakeUpTime in
            // 編集中の起床時間自身はスキップ
            if let existing = existingWakeUpTime, wakeUpTime.id == existing.id {
                return false
            }
            return calendar.isDate(wakeUpTime.date, inSameDayAs: date)
        }

        if conflict != nil {
            showingOverwriteConfirmation = true
        } else {
            Task {
                await saveWakeUpTime(overwriteExisting: false)
                dismiss()
            }
        }
    }

    private func saveWakeUpTime(overwriteExisting: Bool) async {
        do {
            let calendar = Calendar.current

            // 上書きの場合、既存の起床時間を削除
            if overwriteExisting {
                for wakeUpTime in allWakeUpTimes {
                    if let existing = existingWakeUpTime, wakeUpTime.id == existing.id {
                        continue
                    }
                    if calendar.isDate(wakeUpTime.date, inSameDayAs: date) {
                        try? AlarmManager.shared.cancel(id: wakeUpTime.id)
                        modelContext.delete(wakeUpTime)
                    }
                }
            }

            if let existing = existingWakeUpTime {
                // 既存の起床時間を更新
                try? AlarmManager.shared.cancel(id: existing.id)
                existing.time = selectedTime
                existing.updatedAt = Date()
                try await AlarmManager.shared.scheduleAlarm(id: existing.id, date: existing.alarmDate())
            } else {
                // 新しい起床時間を作成
                let wakeUpTime = WakeUpTime(date: date, time: selectedTime)
                try await AlarmManager.shared.scheduleAlarm(id: wakeUpTime.id, date: wakeUpTime.alarmDate())
                modelContext.insert(wakeUpTime)
            }

            try? modelContext.save()
        } catch {
            print("アラームを設定できませんでした。:\(error)")
        }
    }

    private func deleteWakeUpTime() async {
        guard let existing = existingWakeUpTime else { return }

        try? AlarmManager.shared.cancel(id: existing.id)
        modelContext.delete(existing)
        try? modelContext.save()
    }
}
