//
//  EventFormView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI
import SwiftData

struct EventFormView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isFocused: Bool

    @State private var viewModel = EventFormViewModel()
    var event: CalendarEvent?
    var initialDate: Date?

    var body: some View {
        NavigationStack {
            Form {
                Section("基本情報") {
                    TextField("タイトル", text: $viewModel.title)
                        .focused($isFocused)

                    DatePicker("開始", selection: $viewModel.startDate)

                    DatePicker("終了", selection: $viewModel.endDate)

                    if viewModel.startDate >= viewModel.endDate {
                        Text("終了日時は開始日時より後に設定してください")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                }

                Section("詳細") {
                    TextEditor(text: $viewModel.notes)
                        .frame(minHeight: 100)
                        .focused($isFocused)
                }

                Section {
                    CategoryPickerView(selectedCategory: $viewModel.selectedCategory)
                }

                Section {
                    RecurrencePickerView(
                        recurrenceType: $viewModel.recurrenceType,
                        recurrenceInterval: $viewModel.recurrenceInterval,
                        recurrenceEndDate: $viewModel.recurrenceEndDate
                    )
                }
            }
            .navigationTitle(event == nil ? "新規イベント" : "イベント編集")
            .navigationBarTitleDisplayMode(.inline)
            .scrollDismissesKeyboard(.interactively)
            .simultaneousGesture(
                TapGesture().onEnded {
                    isFocused = false
                }
            )
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("キャンセル") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        viewModel.saveEvent(context: modelContext, existingEvent: event)
                        dismiss()
                    }
                    .disabled(!viewModel.isValid)
                }
            }
            .onAppear {
                if let event = event {
                    viewModel.loadEvent(event)
                } else if let initialDate = initialDate {
                    viewModel.startDate = initialDate
                    viewModel.endDate = initialDate.addingTimeInterval(3600)
                }
            }
        }
    }
}
