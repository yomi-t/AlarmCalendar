//
//  RecurrenceRule.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import Foundation

enum RecurrenceType: String, Codable, CaseIterable {
    case none = "なし"
    case daily = "毎日"
    case weekly = "毎週"
    case monthly = "毎月"
    case yearly = "毎年"

    var localizedName: String {
        self.rawValue
    }
}

struct RecurrenceInstance: Identifiable {
    let id: UUID
    let originalEventId: UUID
    let instanceDate: Date
    var instanceStartDate: Date
    var instanceEndDate: Date
    var title: String
    var notes: String
    var categoryName: String
    var colorHex: String
}

struct WakeUpTimeInstance: Identifiable {
    let id: UUID
    let originalWakeUpTimeId: UUID
    let instanceDate: Date
    var time: Date
}
