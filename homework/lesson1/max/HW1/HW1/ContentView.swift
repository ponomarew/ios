//
//  ContentView.swift
//  HW1
//
//  Created by Max Lebedev on 09.07.2026.
//

import SwiftUI

struct ContentView: View {

	@State private var count: Int = 0

    var body: some View {
        VStack(spacing: 8) {
            Text("Value: \(count)")
				.padding()
			HWButton(text: "Increment") {
				count += 1
			}
			.background(RoundedRectangle(cornerRadius: 12)
						.stroke(.mint, lineWidth: 5))
			HWButton(text: "Decrement") {
				count -= 1
			}
			HWButton(text: "Reset") {
				count = 0
			}
			.disabled(count == 0)
			Text("Mood: \(mood())")
				.foregroundStyle(moodColor())
				.padding()
		}
		.padding(.horizontal)

    }

	private func mood() -> String {
		if count > 0 {
			return "Positive"
		}
		if count < 0 {
			return "Negative"
		}
		return "Neutral"
	}

	private func moodColor() -> Color {
		if count > 0 {
			return .green
		}
		if count < 0 {
			return .red
		}
		return .gray
	}
}

struct HWButton: View {

	let text: String
	let action: () -> Void

	@Environment(\.isEnabled) var isEnabled

	var body: some View {
		Button(action: action) {
			Text(text)
				.frame(maxWidth: .infinity)
		}
		.padding()
		.foregroundStyle(.white)
		.background(.black)
		.cornerRadius(12)
		.opacity(isEnabled ? 1 : 0.5)
	}
}

#Preview {
    ContentView()
}
