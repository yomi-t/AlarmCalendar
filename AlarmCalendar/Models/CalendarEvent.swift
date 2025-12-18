//
//  CalendarEvent.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import Foundation
import SwiftData

@Model
final class CalendarEvent {
    var id: UUID
    var title: String
    var startDate: Date
    var endDate: Date
    var notes: String
    var categoryName: String
    var colorHex: String
    var recurrenceType: RecurrenceType
    var recurrenceInterval: Int
    var recurrenceEndDate: Date?
    var excludedDates: [Date]
    var createdAt: Date
    var updatedAt: Date

    init(
        title: String,
        startDate: Date,
        endDate: Date,
        notes: String = "",
        categoryName: String = "その他",
        colorHex: String = "#8E8E93",
        recurrenceType: RecurrenceType = .none,
        recurrenceInterval: Int = 1,
        recurrenceEndDate: Date? = nil,
        excludedDates: [Date] = []
    ) {
        self.id = UUID()
        self.title = title
        self.startDate = startDate
        self.endDate = endDate
        self.notes = notes
        self.categoryName = categoryName
        self.colorHex = colorHex
        self.recurrenceType = recurrenceType
        self.recurrenceInterval = recurrenceInterval
        self.recurrenceEndDate = recurrenceEndDate
        self.excludedDates = excludedDates
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}
