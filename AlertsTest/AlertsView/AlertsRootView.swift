//
//  AlertsRootView.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 19.10.2025.
//

import SwiftUI
import CustomAlert

struct AlertsRootView: View {
	
	// MARK: - Private properties
	
	@State
	private var path = NavigationPath()
	
	// MARK: - Body
	
	var body: some View {
		NavigationStack(path: $path) {
			Button("Root Screen") {
				path.append(Screens.customAlertsTest)
			}
			.navigationDestination(for: Screens.self) { screen in
				switch screen {
				case .customAlertsTest:
					CustomAlertsTest()
				}
			}
		}
	}
}

enum Screens: Hashable {
	case customAlertsTest
}
