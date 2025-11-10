//
//  View+readWindow.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//

import SwiftUI
import WindowReader

extension View {
	
	// MARK: - Internal properties
	
	func readWindow(onChange: @escaping (UIWindow?) -> Void) -> some View {
		background {
			WindowReader { window in
				Color.clear
					.onChange(of: window, perform: onChange)
			}
		}
	}
}
