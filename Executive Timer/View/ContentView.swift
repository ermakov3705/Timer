//
//  ContentView.swift
//  Executive Timer
//
//  Created by Илья Ермаков on 02.09.2025.
//

import SwiftUI

class TimerSettings: ObservableObject {
    @Published var defaultTime: CGFloat = 10
}

struct ContentView: View {
    @StateObject private var timerModel = TimerModel()
    @State private var selectedTab = "Timer"
    
    var body: some View {
        TabView(selection: $selectedTab) {
            TimerView()
                .environmentObject(timerModel)
                .tabItem {
                    Image(systemName: "timer")
                    Text("Timer")
                }
                .tag("Timer")
            TimerSettingsView(selectedTab: $selectedTab)
                .environmentObject(timerModel)
                .tabItem {
                    Image(systemName: "gear")
                    Text("Settings")
                }
                .tag("Settings")
        }
    }
}
