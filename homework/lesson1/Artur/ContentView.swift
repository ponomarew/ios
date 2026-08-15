//
//  ContentView.swift
//  lesson 1
//
//  Created by Артур Асфандияров on 08.04.2026.
//

import SwiftUI

struct ContentView: View {
    @State var count = 0
    
    var body: some View {
        VStack {
            Text("Value: \(count)")
            
            
            Button("+1") {
                count += 1
            }
            
            Button("-1") {
                count -= 1
            }
            Button("Reset") {
                count = 0
            }
            
            Text (mood())
                .foregroundStyle(color())
        }
        
        .padding()
    }
    
    func mood() -> String {
        if count < 0 {
            return "Negative"
        }
        if count == 0 {
            return "Neutral"
        }
        return "Positive"
    }
        func color() -> Color {
            if count < 0 {
                return .red
            }
            if count > 0 {
                return .green
            }
            return .gray
        }
    }

#Preview {
    ContentView()
}
