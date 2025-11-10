//
//  PresenterViewModifier.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 21.10.2025.
//

import SwiftUI
import WindowReader

struct PresenterViewModifier<InnerContent: View>: ViewModifier {
	
	// MARK: - Internal properties
	
	@Binding
	var isPresented: Bool
	
	let presentationStyle: UIModalPresentationStyle
	let animated: Bool
	
	let innerContent: () -> InnerContent
	
	@State
	var presentedViewController: UIHostingController<InnerContent>?
	
	// MARK: - Body
	
	func body(content: Content) -> some View {
		WindowReader { window in
			content
				.onChange(of: isPresented) { _, isPresented in
					guard
						let topViewController = window.rootViewController?.topViewController
					else {
						return
					}
					
					if isPresented {
						let viewController = DismissAwareUIHostingController(rootView: innerContent())
						viewController.view.backgroundColor = .clear
						viewController.onDismiss = {
							self.isPresented = false
						}
						
						viewController.modalPresentationStyle = presentationStyle
						
						DispatchQueue.main.async {
							topViewController.present(viewController, animated: animated)
						}
						
						presentedViewController = viewController
					} else if !isPresented,
							  let presentedViewController,
							  let presentingViewController = presentedViewController.presentingViewController {
						presentingViewController.dismiss(animated: animated)
						self.presentedViewController = nil
					} else if !isPresented, let presentedViewController {
						presentedViewController.dismiss(animated: animated)
						self.presentedViewController = nil
					}
				}
				.onDisappear {
					presentedViewController?.dismiss(animated: animated)
					presentedViewController = nil
				}
		}
	}
}
