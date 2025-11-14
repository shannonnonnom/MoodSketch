//
//  HomeView.swift
//  MoodSketch
//
//  Created by Zih Syuan Kuo on 2025/11/14.
//

import SwiftUI
import Combine

struct HomeView: View {
    @ObservedObject var dataManager: EmotionDataManager
    @State private var showEditor = false
    @State private var todayRecord = DailyEmotionRecord(date: Date())
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                if let record = dataManager.record(for: Date()) {
                    Text("今日主情緒: \(record.dominantEmotion?.displayName ?? "尚未紀錄")")
                        .font(.title2)
                        .padding()
                    
                    HStack {
                        ForEach(EmotionType.allCases) { emotion in
                            Rectangle()
                                .fill(emotion.color)
                                .frame(width: 30, height: 30)
                                .opacity(record.emotions[emotion, default: 0] / 100)
                                .cornerRadius(5)
                        }
                    }
                } else {
                    Text("今日尚未紀錄情緒")
                        .font(.title3)
                        .foregroundColor(.gray)
                }
                
                Button(action: {
                    todayRecord = dataManager.record(for: Date()) ?? DailyEmotionRecord(date: Date())
                    showEditor = true
                }) {
                    Text("編輯今日情緒")
                        .bold()
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
            }
            .navigationTitle("MoodSketch")
        }
        .fullScreenCover(isPresented: $showEditor) {
            DailyEditorView(dataManager: dataManager, record: todayRecord)
        }
    }
}
