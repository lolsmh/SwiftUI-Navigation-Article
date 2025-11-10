//
//  DynamicBottomSheetViewDemo.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 05.11.2025.
//

import SwiftUI

struct DynamicBottomSheetViewDemo: View {
	
	// MARK: - Internal properties
	
	let numbersCount: Int
	
	// MARK: - Body
	
	var body: some View {
		VStack {
			ForEach(0..<numbersCount, id: \.self) { number in
				Text("Number \(number)")
			}
		}
		.frame(maxWidth: .infinity)
	}
}
