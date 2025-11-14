//
//  EmotionSliderRow.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI

struct EmotionSliderRow: View {
    var emotion: EmotionType
    @Binding var value: Double
    
    var body: some View {
        HStack {
            Text(emotion.displayName)
                .frame(width: 100, alignment: .leading)
            Slider(value: $value, in: 0...100)
                .accentColor(emotion.color)
            Text("\(Int(value))%")
                .frame(width: 50, alignment: .trailing)
        }
        .padding(.horizontal)
        .animation(.default, value: value)
    }
}
