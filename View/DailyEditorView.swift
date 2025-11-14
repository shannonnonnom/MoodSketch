//
//  DailyEditorView.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI
import PencilKit

struct DailyEditorView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var dataManager: EmotionDataManager
    @StateObject var sketchVM = SketchViewModel()
    
    @State var record: DailyEmotionRecord
    @State var noteText: String = ""
    @State var showAlert = false
    
    var body: some View {
        NavigationView {
            VStack {
                ScrollView {
                    ForEach(EmotionType.allCases) { emotion in
                        EmotionSliderRow(emotion: emotion, value: Binding(
                            get: { record.emotions[emotion] ?? 0 },
                            set: { record.emotions[emotion] = $0 }
                        ))
                    }
                    
                    TextField("備註...", text: $noteText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                    
                    // PencilKit 畫布
                    PencilCanvasView(canvas: sketchVM.canvas)
                        .frame(height: 300)
                        .border(Color.gray, width: 1)
                        .padding()
                }
                
                Button("Save") {
                    if record.totalValue == 0 {
                        showAlert = true
                    } else {
                        record.note = noteText
                        if let drawingData = sketchVM.saveDrawing() {
                            record.drawingData = drawingData
                        }
                        dataManager.updateRecord(record)
                        dismiss()
                    }
                }
                .padding()
                .alert(isPresented: $showAlert) {
                    Alert(title: Text("警告"), message: Text("請至少調整一種情緒的比例"), dismissButton: .default(Text("OK")))
                }
            }
            .navigationTitle("今日情緒")
        }
        .onAppear {
            noteText = record.note ?? ""
            if let drawingData = record.drawingData {
                sketchVM.loadDrawing(from: drawingData)
            }
        }
    }
}

// PencilKit Canvas Wrapper
struct PencilCanvasView: UIViewRepresentable {
    var canvas: PKCanvasView
    func makeUIView(context: Context) -> PKCanvasView { canvas }
    func updateUIView(_ uiView: PKCanvasView, context: Context) {}
}
