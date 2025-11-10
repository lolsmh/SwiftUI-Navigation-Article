//
//  BottomSheetViewModifier.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 05.11.2025.
//

import SwiftUI

struct BottomSheetViewModifier: ViewModifier {
	
	// MARK: - Private properties
	
	@State
	private var contentHeight: CGFloat = .zero
	
	// MARK: - Body
	
	func body(content: Content) -> some View {
		VStack(spacing: .zero) {
			Text("Header")
				.font(.title3)
				.padding(12)
			
			Divider()
			
			ViewThatFits(in: .vertical) {
				content
				
				ScrollView {
					content
				}
			}
		}
		.readFrame { frame in
			contentHeight = frame.size.height
		}
		.presentationDetents(
			contentHeight > .zero ? [.height(contentHeight)] : [.medium]
		)
	}
}
