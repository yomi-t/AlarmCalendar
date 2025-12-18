import Foundation
import SwiftData

@Model
final class WakeUpTime {
    var id: UUID
    var date: Date
    var time: Date
    var createdAt: Date
    var updatedAt: Date
    
    func alarmDate() -> Date {
        let year = Calendar.current.component(.year, from: date)
        let month = Calendar.current.component(.month, from: date)
        let day = Calendar.current.component(.day, from: date)
        let hour = Calendar.current.component(.hour, from: time)
        let minute = Calendar.current.component(.minute, from: time)
        let dateComponents = DateComponents(
            calendar: .current,
            year: year,
            month: month,
            day: day,
            hour: hour,
            minute: minute
        )
        return Calendar.current.date(from: dateComponents)!
    }

    init(date: Date, time: Date) {
        self.id = UUID()
        self.date = date.startOfDay
        self.time = time
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}
