//
//  View+present.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//

import SwiftUI

extension View {
	
	// MARK: - Internal methods
	
	@MainActor
	func present<Content: View>(
		isPresented: Binding<Bool>,
		style: UIModalPresentationStyle = .automatic,
		animated: Bool = false,
		@ViewBuilder content: @escaping () -> Content
	) -> some View {
		modifier(
			PresenterViewModifier(
				isPresented: isPresented,
				presentationStyle: style,
				animated: animated,
				innerContent: content
			)
		)
	}
}
