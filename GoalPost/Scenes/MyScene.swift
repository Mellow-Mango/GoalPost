//
//  MyScene.swift
//  GoalPost
//
//  Created by Joshua Browning on 12/24/25.
//

import SwiftUI

struct MyScene: Scene {
    var body: some Scene {
        WindowGroup {
            TabView {
                
                // Social feed view with your posts among other people's
                FeedView()
                    .tabItem {
                        Label("Feed", systemImage: "person.2")
                    }
                
                // Main page view with goals listed
                ContentView()
                    .tabItem {
                        Label("Goals", systemImage: "camera")
                    }
                
                // Calendar display with daily completion percentage
                CalendarView()
                    .tabItem {
                        Label("Calendar", systemImage: "calendar")
                    }
            }
        }
    }
}
