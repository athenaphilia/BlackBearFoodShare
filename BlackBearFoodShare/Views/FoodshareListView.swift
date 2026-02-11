//
//  FoodshareListView.swift
//  BlackBearFoodShare
//
//  Created by Corey Kaulenas on 12/1/25.
//

import SwiftUI

func scheduleNotifications() {
    let center = UNUserNotificationCenter.current()
    let content = UNMutableNotificationContent()
    content.title = "Notification"
    content.body = "Test"
    
    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5.0, repeats: false)
    
    let request = UNNotificationRequest(identifier: "com.example.mynotification", content: content, trigger: trigger)
    
    center.add(request)
    center.getPendingNotificationRequests { requests in
            print("Pending notifications", requests.count)
            for r in requests {
                print("\n", r.identifier)
            }
        }
}


struct FoodshareListView: View {
    @EnvironmentObject var store: FoodshareStore
    @State private var showingCreate = false

    var body: some View {
        NavigationView {
            List(store.items) { item in
                NavigationLink(destination: FoodshareItemView(item: item)) {
                    FoodshareRow(item: item)
                }
            }
            .navigationTitle("Foodshare")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingCreate = true }) {
                        Image(systemName: "plus")
                            .font(.title2)
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Notification") {
                        print("Pressed")
                        scheduleNotifications()
                    }
                }
            }
            .sheet(isPresented: $showingCreate) {
                FoodShareCreationView()
                    .environmentObject(store)
            }
        }
    }
}


#Preview {
    FoodshareListView().environmentObject(FoodshareStore())
}
