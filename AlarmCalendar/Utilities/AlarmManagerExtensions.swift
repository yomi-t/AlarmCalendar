import AlarmKit
import SwiftUI

extension AlarmManager {
    
    // アラームを鳴らすための権限をリクエスト
    func requestAlarmAuth() async {
        do {
            let manager = AlarmManager.shared
            let status = try await manager.requestAuthorization()
        } catch {
            print("アラームの権限のリクエストに失敗")
        }
    }
    
    // アラームを鳴らす権限が許可されているかをチェックする
    func checkAuthorization() -> Void {
        switch AlarmManager.shared.authorizationState {
        case .authorized:
            print("許可済み")
        case .notDetermined:
            print("まだリクエストしていません")
            Task {
                await requestAlarmAuth()
            }
        case .denied:
            print("許可されていません")
        @unknown default:
            print("Unknown")
        }
    }
    
    func scheduleAlarm(id: UUID, date: Date) async throws {
        typealias AlarmConfiguration = AlarmManager.AlarmConfiguration<AlarmData>

        let scheduleFixed = Alarm.Schedule.fixed(date)
        
        let attributes = alarmAttributes()
        
        let alarmConfiguration = AlarmConfiguration(
            schedule: scheduleFixed,
            attributes: attributes,
            secondaryIntent: SnoozeIntent(id: id)
        )
        
        let alarm = try await AlarmManager.shared.schedule(id: id, configuration: alarmConfiguration)
        print(alarm)
    }
    
    func scheduleAlarm(id: UUID, preAlertSecond: Double, postAlertSecond: Double = 5) async throws {
        typealias AlarmConfiguration = AlarmManager.AlarmConfiguration<AlarmData>
        
        let countdownDuration = Alarm.CountdownDuration(preAlert: preAlertSecond, postAlert: postAlertSecond)
        
        let attributes = alarmAttributes()
        
        let alarmConfiguration = AlarmConfiguration(
            countdownDuration: countdownDuration,
            attributes: attributes,
            secondaryIntent: SnoozeIntent(id: id)
        )
        
        let alarm = try await AlarmManager.shared.schedule(id: id, configuration: alarmConfiguration)
        print(alarm)
    }
    
    private func alarmAttributes() -> AlarmAttributes<AlarmData> {
        let snoozeButton = AlarmButton(
            text: "Snooze",
            textColor: .white,
            systemImageName: "repeat.circle",
        )
        
        let alertPresentation = AlarmPresentation.Alert(
            title: "Good Morning!",
            secondaryButton: snoozeButton,
            secondaryButtonBehavior: .countdown
        )
        
        let attributes = AlarmAttributes<AlarmData>(
            presentation: AlarmPresentation(
                alert: alertPresentation),
            tintColor: Color.green)
        
        return attributes
    }
}
