//
//  EventFormViewModel.swift
//  AlarmCalendar
//
//  Created by TAIGA ITO on 2025/12/18.
//

import Foundation
import SwiftData

@Observable
class EventFormViewModel {
    var title: String = ""
    var startDate: Date = Date()
    var endDate: Date = Date().addingTimeInterval(3600)
    var notes: String = ""
    var selectedCategory: EventCategory = EventCategory.defaultCategories[4]
    var recurrenceType: RecurrenceType = .none
    var recurrenceInterval: Int = 1
    var recurrenceEndDate: Date?

    var isValid: Bool {
        !title.isEmpty && startDate < endDate
    }

    func saveEvent(context: ModelContext, existingEvent: CalendarEvent? = nil) {
        if let existing = existingEvent {
            existing.title = title
            existing.startDate = startDate
            existing.endDate = endDate
            existing.notes = notes
            existing.categoryName = selectedCategory.name
            existing.colorHex = selectedCategory.colorHex
            existing.recurrenceType = recurrenceType
            existing.recurrenceInterval = recurrenceInterval
            existing.recurrenceEndDate = recurrenceEndDate
            existing.updatedAt = Date()
        } else {
            let event = CalendarEvent(
                title: title,
                startDate: startDate,
                endDate: endDate,
                notes: notes,
                categoryName: selectedCategory.name,
                colorHex: selectedCategory.colorHex,
                recurrenceType: recurrenceType,
                recurrenceInterval: recurrenceInterval,
                recurrenceEndDate: recurrenceEndDate
            )
            context.insert(event)
        }

        try? context.save()
    }

    func loadEvent(_ event: CalendarEvent) {
        title = event.title
        startDate = event.startDate
        endDate = event.endDate
        notes = event.notes
        recurrenceType = event.recurrenceType
        recurrenceInterval = event.recurrenceInterval
        recurrenceEndDate = event.recurrenceEndDate
        selectedCategory = EventCategory.category(named: event.categoryName)
    }

    func reset() {
        title = ""
        startDate = Date()
        endDate = Date().addingTimeInterval(3600)
        notes = ""
        selectedCategory = EventCategory.defaultCategories[4]
        recurrenceType = .none
        recurrenceInterval = 1
        recurrenceEndDate = nil
    }
}
