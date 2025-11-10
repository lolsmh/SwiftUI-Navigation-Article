//
//  DismissAwareUIHostingController.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 24.10.2025.
//

import SwiftUI

final class DismissAwareUIHostingController<RootView: View>: UIHostingController<RootView> {
	
	// MARK: - Internal properties
	
	var onDismiss: (() -> Void)?
	
	// MARK: - Internal methods
	
	override func viewDidDisappear(_ animated: Bool) {
		super.viewDidDisappear(animated)
		
		if isBeingDismissed {
			onDismiss?()
		}
	}
}
