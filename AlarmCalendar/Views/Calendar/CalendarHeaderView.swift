//
//  CalendarHeaderView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI

struct CalendarHeaderView: View {
    let currentMonth: Date
    let onPrevious: () -> Void
    let onNext: () -> Void
    let onToday: () -> Void

    var body: some View {
        HStack {
            Text(currentMonth.monthYearString)
                .font(.title2)
                .fontWeight(.bold)

            Spacer()

            Button {
                onToday()
            } label: {
                Text("今日")
                    .font(.subheadline)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color(.systemGray5))
                    .cornerRadius(8)
            }

            Button {
                onPrevious()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.title3)
                    .padding(8)
                    .background(Color(.systemGray6))
                    .clipShape(Circle())
            }

            Button {
                onNext()
            } label: {
                Image(systemName: "chevron.right")
                    .font(.title3)
                    .padding(8)
                    .background(Color(.systemGray6))
                    .clipShape(Circle())
            }
        }
        .padding()
    }
}
