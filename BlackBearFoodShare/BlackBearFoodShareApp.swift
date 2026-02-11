//
//  BlackBearFoodShareApp.swift
//  BlackBearFoodShare
//
//  Created by Corey Kaulenas on 11/24/25.
//

import SwiftUI
import UserNotifications

@main
struct MyApp: App {
    
    init() {
        Task{
            let center = UNUserNotificationCenter.current()
            do {
                try await center.requestAuthorization(options: [.alert, .sound, .badge, .provisional])
                print("Notifications are enabled")
            } catch {
                print("Error")
            }
        }
    }
    
    @StateObject var store = FoodshareStore()

    var body: some Scene {
        WindowGroup {
            FoodshareListView()
                .environmentObject(store)
        }
    }
}

#Preview {
    FoodshareListView().environmentObject(FoodshareStore())
}
