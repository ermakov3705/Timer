//
//  TimerSettingsView.swift
//  Executive Timer
//
//  Created by Илья Ермаков on 02.09.2025.
//

import SwiftUI

struct TimerSettingsView: View {
    @EnvironmentObject var timer: TimerModel
    @Binding var selectedTab: String
    
    var body: some View {
        NavigationView {
            VStack (spacing: 30) {
                Text ("⏱ Настройки таймера")
                    .font(.title2)
                    .bold()
                
                VStack {
                    Text("Время: \(Int(timer.defaultTime)) сек.")
                        .font(.headline)
                    Slider(value: $timer.defaultTime, in: 5...120, step: 5)
                        .accentColor(.blue)
                        .padding(.horizontal)
                        .onChange(of: timer.defaultTime) { _, newValue in
                            timer.countDownTime = newValue
                        }
                }
                
                Button(action: {
                    timer.resert()
                    timer.start()
                    selectedTab = "Timer"
                }) {
                    Text("Запустить таймер")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(radius: 4)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding()
        }
    }
}
