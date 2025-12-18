//
//  EventCategory.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import SwiftUI

struct EventCategory: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let color: Color
    let colorHex: String

    static let defaultCategories: [EventCategory] = [
        EventCategory(name: "仕事", color: .blue, colorHex: "#007AFF"),
        EventCategory(name: "個人", color: .green, colorHex: "#34C759"),
        EventCategory(name: "家族", color: .orange, colorHex: "#FF9500"),
        EventCategory(name: "趣味", color: .purple, colorHex: "#AF52DE"),
        EventCategory(name: "その他", color: .gray, colorHex: "#8E8E93")
    ]

    static func category(named name: String) -> EventCategory {
        defaultCategories.first { $0.name == name } ?? defaultCategories[4]
    }
}
