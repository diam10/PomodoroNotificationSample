import SwiftUI
import UserNotifications

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Button("ポモドーロ開始 (25分後に通知)") {
                scheduleNotification(
                    title: "作業終了！",
                    body: "どぉ？進んでる？",
                    seconds: 5
                )
            }
            
            Button("休憩開始 (5分後に通知)") {
                scheduleNotification(
                    title: "休憩終了！",
                    body: "……あのさ、俺のこと見てる場合じゃなくな〜い？",
                    seconds: 5
                )
            }
        }
        .font(.title2)
        .padding()
    }
    
    /// 通知をスケジュールする共通関数
    func scheduleNotification(title: String, body: String, seconds: TimeInterval) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().add(request)
    }
}

