//
//  SketchViewModel.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import Foundation
import SwiftUI
import PencilKit
import Combine

class SketchViewModel: ObservableObject {
    @Published var canvas = PKCanvasView()
    
    init() {
        // Optional: configure the canvas here if needed
        canvas.backgroundColor = .clear
        canvas.isOpaque = false
        canvas.drawingPolicy = .anyInput
    }
    
    func saveDrawing() -> Data? {
        return canvas.drawing.dataRepresentation()
    }
    
    func loadDrawing(from data: Data) {
        if let drawing = try? PKDrawing(data: data) {
            canvas.drawing = drawing
        }
    }
}
