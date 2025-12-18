//
//  RecurrencePickerView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI

struct RecurrencePickerView: View {
    @Binding var recurrenceType: RecurrenceType
    @Binding var recurrenceInterval: Int
    @Binding var recurrenceEndDate: Date?

    @State private var hasEndDate = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("繰り返し")
                .font(.headline)

            Picker("繰り返し", selection: $recurrenceType) {
                ForEach(RecurrenceType.allCases, id: \.self) { type in
                    Text(type.localizedName).tag(type)
                }
            }
            .pickerStyle(.segmented)

            if recurrenceType != .none {
                HStack {
                    Text("間隔")
                    Spacer()
                    Stepper("\(recurrenceInterval)", value: $recurrenceInterval, in: 1...99)
                }

                Toggle("終了日を設定", isOn: $hasEndDate)
                    .onChange(of: hasEndDate) { _, newValue in
                        if newValue {
                            recurrenceEndDate = Calendar.current.date(byAdding: .month, value: 1, to: Date())
                        } else {
                            recurrenceEndDate = nil
                        }
                    }

                if hasEndDate {
                    DatePicker(
                        "終了日",
                        selection: Binding(
                            get: { recurrenceEndDate ?? Date() },
                            set: { recurrenceEndDate = $0 }
                        ),
                        displayedComponents: [.date]
                    )
                }
            }
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .cornerRadius(12)
        .onAppear {
            hasEndDate = recurrenceEndDate != nil
        }
    }
}
