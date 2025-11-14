
import SwiftUI
import PencilKit

struct SketchCanvasView: UIViewRepresentable {
    @Binding var canvas: PKCanvasView
    
    func makeUIView(context: Context) -> PKCanvasView {
        canvas.allowsFingerDrawing = true
        canvas.backgroundColor = UIColor.systemBackground
        return canvas
    }
    
    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        // 這裡可以更新畫布狀態，如果需要
    }
}
