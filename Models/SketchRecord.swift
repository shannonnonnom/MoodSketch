//
//  SketchRecord.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import Foundation

struct SketchRecord: Identifiable, Codable {
    let id: UUID
    let date: Date
    var data: Data
    var note: String?
    
    init(date: Date, data: Data, note: String? = nil) {
        self.id = UUID()
        self.date = date
        self.data = data
        self.note = note
    }
}
