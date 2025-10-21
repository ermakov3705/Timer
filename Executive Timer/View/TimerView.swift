//
//  ContentView.swift
//  Executive Timer
//
//  Created by Илья Ермаков on 28.08.2025.
//

import SwiftUI

struct TimerView: View {
    @EnvironmentObject var timer: TimerModel

    var progress: CGFloat {
        timer.countDownTime / timer.defaultTime
    }
    
    var body: some View {
        
        let countDownColor: Color = {
            switch timer.countDownTime {
            case 6... : return Color.green
            case 3..<6 : return Color.yellow
            default: return Color.red
            }
        } ()
        
        let strokeStyle = StrokeStyle(lineWidth: 15, lineCap: .round)
        
        let buttonIcon = timer.isRunning ? "pause.rectangle.fill" : "play.rectangle.fill"
        
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.2), style: strokeStyle)
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 3)
            
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    LinearGradient(
                        gradient: Gradient(colors: [countDownColor, countDownColor.opacity(0.6)]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    style: strokeStyle
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeOut, value: progress)
                .shadow(color: countDownColor.opacity(0.5), radius: 8, x: 0, y: 4)
            
            HStack (spacing: 25) {
                Image(systemName: buttonIcon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30)
                    .foregroundColor(.white)
                    .padding(15)
                    .background(Circle().fill(Color.blue))
                    .shadow(radius: 5)
                    .onTapGesture { timer.isRunning ? timer.pause() : timer.start()}
                
                Text("\(Int(timer.countDownTime))")
                    .font(.largeTitle)
                    .foregroundColor(.primary)
                
                Image(systemName: "gobackward")
                    .foregroundColor(.white)
                    .font(.title)
                    .padding(15)
                    .background(Circle().fill(Color.red))
                    .shadow(radius: 5)
                    .onTapGesture {
                        timer.resert()
                    }
            }
        }
        .frame(width: 300, height: 300)
    }
}
