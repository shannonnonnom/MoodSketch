//
//  ColorExtensions.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI

extension Color {
    static let rageColor = Color(.systemPink).opacity(0.9)
    static let vigilanceColor = Color.orange.opacity(0.8)
    static let ecstasyColor = Color.yellow
    static let admirationColor = Color.green.opacity(0.8)
    static let terrorColor = Color.teal
    static let amazementColor = Color.cyan
    static let griefColor = Color.indigo
    static let loathingColor = Color.purple.opacity(0.8)
    
    static func emotionColor(for type: EmotionType) -> Color {
        switch type {
        case .rage: return .rageColor
        case .vigilance: return .vigilanceColor
        case .ecstasy: return .ecstasyColor
        case .admiration: return .admirationColor
        case .terror: return .terrorColor
        case .amazement: return .amazementColor
        case .grief: return .griefColor
        case .loathing: return .loathingColor
        }
    }
}
