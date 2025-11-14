//
//  CalenderDayCell.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI

struct CalendarDayCell: View {
    var date: Date
    var record: DailyEmotionRecord?
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 5)
                .fill(record?.dominantEmotion?.color.opacity(0.3) ?? Color.clear)
            VStack {
                Text("\(Calendar.current.component(.day, from: date))")
                    .font(.caption)
                    .foregroundColor(.primary)
                
                if let record = record {
                    Circle()
                        .fill(record.dominantEmotion?.color ?? Color.gray)
                        .frame(width: 10, height: 10)
                }
            }
        }
    }
}
