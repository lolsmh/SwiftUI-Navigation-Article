//
//  DynamicSheetsTest.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 27.10.2025.
//

import SwiftUI

struct DynamicSheetsView: View {
	
	// MARK: - Private properties
	
	@State
	private var showsFirstBottomSheet = false
	
	@State
	private var showsSecondBottomSheet = false
	
	@State
	private var showsFirstUIKitBottomSheet = false
	
	@State
	private var showsSecondUIKitBottomSheet = false
	
	// MARK: - Body
	
	var body: some View {
		VStack {
			Button("Show SwiftUI Bottom Sheet") {
				showsFirstBottomSheet = true
			}
			
			Button("Show SwiftUI Second Sheet") {
				showsSecondBottomSheet = true
			}
			
			Button("Show UIKit Bottom Sheet") {
				showsFirstUIKitBottomSheet = true
			}
			
			Button("Show UIKit Second Sheet") {
				showsSecondUIKitBottomSheet = true
			}
		}
		.sheet(isPresented: $showsFirstBottomSheet) {
			DynamicBottomSheetViewDemo(numbersCount: 20)
				.modifier(BottomSheetViewModifier())
		}
		.sheet(isPresented: $showsSecondBottomSheet) {
			DynamicBottomSheetViewDemo(numbersCount: 100)
				.modifier(BottomSheetViewModifier())
		}
		.panModalBottomSheet(
			isPresented: $showsFirstUIKitBottomSheet,
			content: {
				DynamicBottomSheetViewDemo(numbersCount: 20)
			}
		)
		.panModalBottomSheet(
			isPresented: $showsSecondUIKitBottomSheet,
			content: {
				DynamicBottomSheetViewDemo(numbersCount: 100)
			}
		)
	}
}
