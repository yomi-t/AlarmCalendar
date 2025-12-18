import AppIntents
import AlarmKit

struct SnoozeIntent: LiveActivityIntent {
    @Parameter(title: "alarmID")
    var alarmID: String
    
    static var title: LocalizedStringResource = "Snooze"
    
    func perform() async throws -> some IntentResult {
        guard let id = UUID(uuidString: alarmID) else {
            print("Invalid UUID string: \(alarmID)")
            return .result()
        }
        Task {
            try AlarmManager.shared.stop(id: id)
            try await AlarmManager.shared.scheduleAlarm(id: id, preAlertSecond: 10)
        }
        return .result()
    }
    
    init(id: UUID) {
        self.alarmID = id.uuidString
    }
    
    init() {
        self.alarmID = ""
    }
}
