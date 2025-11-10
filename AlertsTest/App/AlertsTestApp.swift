//
//  AlertsTestApp.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 19.10.2025.
//

import SwiftUI

@main
struct AlertsTestApp: App {
    var body: some Scene {
        WindowGroup {
			TabView {
				Tab(
					"Alerts",
					systemImage: "widget.small",
					content: {
						AlertsRootView()
					}
				)
				
				Tab(
					"Sheets",
					systemImage: "chart.bar.horizontal.page",
					content: {
						DynamicSheetsView()
					}
				)
			}
        }
    }
}
