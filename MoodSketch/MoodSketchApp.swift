//
//  MoodSketchApp.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI
import Combine

@main
struct MoodSketchApp: App {
    @StateObject var dataManager = EmotionDataManager()
    
    var body: some Scene {
        WindowGroup {
            TabView {
                HomeView(dataManager: dataManager)
                    .tabItem { Label("Today", systemImage: "sun.max") }
                
                CalendarView(dataManager: dataManager)
                    .tabItem { Label("Calendar", systemImage: "calendar") }
                
                SketchPreviewView()
                    .tabItem { Label("Sketches", systemImage: "paintpalette") }
                
                MonthlySummaryView(dataManager: dataManager)
                    .tabItem { Label("Summary", systemImage: "chart.pie") }
            }
        }
    }
}
