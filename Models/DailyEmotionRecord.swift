//
//  DailyEmotionRecord.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import Foundation

struct DailyEmotionRecord: Identifiable, Codable {
    let id: UUID
    let date: Date
    var emotions: [EmotionType: Double]
    var note: String?
    var drawingData: Data?
    
    init(date: Date) {
        self.id = UUID()
        self.date = date
        self.note = nil
        self.drawingData = nil
        self.emotions = [:]
        EmotionType.allCases.forEach { emotions[$0] = 0 }
    }
    
    var dominantEmotion: EmotionType? {
        emotions.max { $0.value < $1.value }?.key
    }
    
    var totalValue: Double {
        emotions.values.reduce(0, +)
    }
}
