//
//  CustomAlertsTest.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 21.10.2025.
//

import SwiftUI
import CustomAlert

struct CustomAlertsTest: View {
	
	// MARK: - Private properties
	
	@State
	private var isCustomAlertPresented = false
	
	@State
	private var isSystemAlertPresented = false
	
	@State
	private var isUIKitAlertPresented = false
	
	@State
	private var isModalScreenPresented = false
	
	// MARK: - Body
	
	var body: some View {
		VStack(spacing: 16) {
			Button("Present System Alert") {
				isSystemAlertPresented = true
				
				Task {
					try? await Task.sleep(for: .seconds(2))
					
					isModalScreenPresented = true
				}
			}
			
			Button("Present Custom Alert") {
				isCustomAlertPresented = true
				
				Task {
					try? await Task.sleep(for: .seconds(2))
					
					isModalScreenPresented = true
				}
			}
			
			Button("Present Alert with UIKit") {
				isUIKitAlertPresented = true
				
				Task {
					try? await Task.sleep(for: .seconds(2))
					
					isModalScreenPresented = true
				}
			}
		}
		.alert("System Alert", isPresented: $isSystemAlertPresented) {
			Text("Presenting Modal Screen in 2 seconds")
		}
		.customAlert("Custom Alert", isPresented: $isCustomAlertPresented) {
			Text("Presenting Modal Screen in 2 seconds")
			
			Button("Close") {
				isCustomAlertPresented = false
			}
			.buttonStyle(.borderedProminent)
		}
		.present(
			isPresented: $isUIKitAlertPresented,
			style: .overFullScreen,
			animated: false,
			content: {
				VStack {
					RoundedRectangle(cornerRadius: 16)
						.fill(.white)
						.frame(width: 300, height: 200)
						.overlay {
							VStack(alignment: .leading, spacing: 8) {
								Text("Custom alert")
									.font(.title3)
								
								Text("Subtitle")
								
								Button("Button") {
									
								}
								.buttonStyle(.bordered)
							}
						}
				}
				.frame(maxWidth: .infinity, maxHeight: .infinity)
				.background {
					Color.black.opacity(0.2)
						.ignoresSafeArea()
				}
				.animation(.smooth)
			}
		)
		.fullScreenCover(isPresented: $isModalScreenPresented) {
			Text("Modal Screen")
			
			Button("Close Modal Screen") {
				isModalScreenPresented = false
			}
		}
	}
}
