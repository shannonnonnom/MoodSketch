//
//  CalenderView.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI
import Combine

struct CalendarView: View {
    @ObservedObject var dataManager: EmotionDataManager
    @State private var selectedDate = Date()
    @State private var showEditor = false
    @State private var editRecord = DailyEmotionRecord(date: Date())
    
    var body: some View {
        VStack {
            let daysInMonth = generateDaysInMonth(for: selectedDate)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7)) {
                ForEach(daysInMonth, id: \.self) { day in
                    CalendarDayCell(date: day, record: dataManager.record(for: day))
                        .onTapGesture {
                            editRecord = dataManager.record(for: day) ?? DailyEmotionRecord(date: day)
                            showEditor = true
                        }
                        .frame(height: 50)
                }
            }
            .padding()
        }
        .navigationTitle("日曆")
        .fullScreenCover(isPresented: $showEditor) {
            DailyEditorView(dataManager: dataManager, record: editRecord)
        }
    }
    
    func generateDaysInMonth(for date: Date) -> [Date] {
        var days: [Date] = []
        let cal = Calendar.current
        guard let range = cal.range(of: .day, in: .month, for: date),
              let firstDay = cal.date(from: cal.dateComponents([.year, .month], from: date)) else { return days }
        
        for day in range {
            if let d = cal.date(byAdding: .day, value: day-1, to: firstDay) {
                days.append(d)
            }
        }
        return days
    }
}
