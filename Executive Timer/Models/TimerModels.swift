//
//  Untitled.swift
//  Executive Timer
//
//  Created by Илья Ермаков on 29.09.2025.
//

import SwiftUI
import Combine

class TimerModel: ObservableObject {
    @Published var defaultTime: CGFloat
    @Published var countDownTime: CGFloat
    @Published var isRunning: Bool = false
    
    private var timerCancellable: AnyCancellable?
    
    init(defaultTime: CGFloat = 10) {
        self.defaultTime = defaultTime
        self.countDownTime = defaultTime
    }
    
    func start() {
        isRunning = true
        timerCancellable = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }
    
    func pause() {
        isRunning = false
        timerCancellable?.cancel()
    }
    func resert () {
        pause()
        countDownTime = defaultTime
    }
    
    private func tick() {
        guard isRunning else {return }
        
        if countDownTime > 0 {
            countDownTime -= 1
        } else {
            resert()
        }
    }
}
