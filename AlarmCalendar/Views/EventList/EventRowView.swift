//
//  EventRowView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI

struct EventRowView: View {
    let instance: RecurrenceInstance

    var body: some View {
        HStack(spacing: 12) {
            Rectangle()
                .fill(Color(hex: instance.colorHex))
                .frame(width: 4)

            VStack(alignment: .leading, spacing: 4) {
                Text(instance.title)
                    .font(.headline)

                HStack(spacing: 8) {
                    Image(systemName: "clock")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text("\(instance.instanceStartDate.timeString) - \(instance.instanceEndDate.timeString)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                if !instance.notes.isEmpty {
                    Text(instance.notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }

                HStack {
                    Circle()
                        .fill(Color(hex: instance.colorHex))
                        .frame(width: 12, height: 12)

                    Text(instance.categoryName)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()
        }
        .padding(.vertical, 8)
    }
}
