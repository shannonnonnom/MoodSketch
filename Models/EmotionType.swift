//
//  EmotionType.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI

enum EmotionType: String, CaseIterable, Identifiable, Codable {
    case rage, vigilance, ecstasy, admiration, terror, amazement, grief, loathing
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .rage: return "Rage"
        case .vigilance: return "Vigilance"
        case .ecstasy: return "Ecstasy"
        case .admiration: return "Admiration"
        case .terror: return "Terror"
        case .amazement: return "Amazement"
        case .grief: return "Grief"
        case .loathing: return "Loathing"
        }
    }
    
    var color: Color {
        switch self {
        case .rage: return Color(.systemPink).opacity(0.9)
        case .vigilance: return Color.orange.opacity(0.8)
        case .ecstasy: return Color.yellow
        case .admiration: return Color.green.opacity(0.8)
        case .terror: return Color.teal
        case .amazement: return Color.cyan
        case .grief: return Color.indigo
        case .loathing: return Color.purple.opacity(0.8)
        }
    }
}
