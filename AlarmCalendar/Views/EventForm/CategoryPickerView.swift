//
//  CategoryPickerView.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI

struct CategoryPickerView: View {
    @Binding var selectedCategory: EventCategory

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("カテゴリ")
                .font(.headline)

            ForEach(EventCategory.defaultCategories) { category in
                Button {
                    selectedCategory = category
                } label: {
                    HStack {
                        Circle()
                            .fill(category.color)
                            .frame(width: 20, height: 20)

                        Text(category.name)
                            .foregroundStyle(.primary)

                        Spacer()

                        if selectedCategory.name == category.name {
                            Image(systemName: "checkmark")
                                .foregroundStyle(.blue)
                        }
                    }
                    .padding(.vertical, 8)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .cornerRadius(12)
    }
}
