//
//  EmotionDataManager.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import Foundation
import Combine

class EmotionDataManager: ObservableObject {
    private let storageKey = "dailyRecords"
    
    @Published var records: [DailyEmotionRecord] = []
    
    init() {
        load()
    }
    
    private func loadRawData() -> Data {
        UserDefaults.standard.data(forKey: storageKey) ?? Data()
    }
    
    private func saveRawData(_ data: Data) {
        UserDefaults.standard.set(data, forKey: storageKey)
    }
    
    func load() {
        let rawData = loadRawData()
        if let decoded = try? JSONDecoder().decode([DailyEmotionRecord].self, from: rawData) {
            self.records = decoded
        } else {
            self.records = []
        }
    }
    
    func save() {
        if let encoded = try? JSONEncoder().encode(records) {
            saveRawData(encoded)
        }
    }
    
    func updateRecord(_ record: DailyEmotionRecord) {
        if let index = records.firstIndex(where: { $0.date.isSameDay(as: record.date) }) {
            records[index] = record
        } else {
            records.append(record)
        }
        save()
    }
    
    func record(for date: Date) -> DailyEmotionRecord? {
        records.first { $0.date.isSameDay(as: date) }
    }
    
    func monthlyStats(for month: Date) -> [EmotionType: Double] {
        let monthRecords = records.filter { $0.date.isSameMonth(as: month) }
        var summary = [EmotionType: Double]()
        EmotionType.allCases.forEach { summary[$0] = 0 }
        for r in monthRecords {
            for (emotion, value) in r.emotions {
                summary[emotion, default: 0] += value
            }
        }
        return summary
    }
}
