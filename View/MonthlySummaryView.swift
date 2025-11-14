//
//  MonthlySummaryView.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI
import Charts // SwiftUI Charts (SPM)
import Combine

struct MonthlySummaryView: View {
    @ObservedObject var dataManager: EmotionDataManager
    @State private var selectedMonth = Date()
    
    var body: some View {
        VStack {
            DatePicker("選擇月份", selection: $selectedMonth, displayedComponents: [.date])
                .datePickerStyle(.compact)
                .padding()
            
            let stats = dataManager.monthlyStats(for: selectedMonth)
            
            Chart {
                ForEach(EmotionType.allCases) { emotion in
                    BarMark(
                        x: .value("Emotion", emotion.displayName),
                        y: .value("Value", stats[emotion] ?? 0)
                    )
                    .foregroundStyle(emotion.color)
                }
            }
            .frame(height: 300)
            .padding()
        }
        .navigationTitle("月度統計")
    }
}
