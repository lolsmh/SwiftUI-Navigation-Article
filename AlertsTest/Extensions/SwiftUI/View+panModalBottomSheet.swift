//
//  View+panModalBottomSheet.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 10.11.2025.
//

import SwiftUI

extension View {
	
	// MARK: - Internal methods
	
	func panModalBottomSheet<Content: View>(
		isPresented: Binding<Bool>,
		@ViewBuilder content: @escaping () -> Content
	) -> some View {
		modifier(
			PanModalBottomSheetViewModifier(
				isPresented: isPresented,
				innerContent: content
			)
		)
	}
}
