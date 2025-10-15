//
//  PomodoroNotificationSampleApp.swift
//  PomodoroNotificationSample
//
//  Created by diam on 2025/09/23.
//
import SwiftUI
import UserNotifications

@main
struct PomodoroNotificationSampleApp: App {
    // UIApplicationDelegateAdaptor を使ってデリゲートを接続
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                print("通知が許可されました")
            } else {
                print("通知が拒否されました")
            }
        }
        
        center.delegate = self // ← フォアグラウンド通知用にデリゲート設定
        
        return true
    }
    
    // フォアグラウンドでも通知を表示
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.banner, .sound])
    }
}

