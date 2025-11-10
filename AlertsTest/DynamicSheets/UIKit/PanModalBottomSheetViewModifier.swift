//
//  PanModalBottomSheetViewModifier.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//

import SwiftUI
import WindowReader
import PanModal

@MainActor
public struct PanModalBottomSheetViewModifier<InnerContent: View>: ViewModifier {
	
	// MARK: - Public typealiases
	
	public typealias DismissCompletion = () -> Void
	public typealias DismissAction = (@escaping DismissCompletion) -> Void
	public typealias ContentClosure = () -> InnerContent
	
	// MARK: - Private properties
	
	@Binding
	private var isPresented: Bool
	private let innerContent: ContentClosure
	
	init(
		isPresented: Binding<Bool>,
		innerContent: @escaping ContentClosure
	) {
		self._isPresented = isPresented
		self.innerContent = innerContent
	}
	
	// MARK: - Private properties
	
	@State
	private var currentWindow: UIWindow?
	
	@State
	private var panModalPresentable: BottomSheetViewController<UIHostingBottomSheetController<InnerContent>>?
	
	// MARK: - Body
	
	public func body(content: Content) -> some View {
		WindowReader { window in
			content
				.onChange(of: isPresented) { _, isPresented in
					guard
						let topViewController = window.rootViewController?.topViewController
					else {
						return
					}
					
					if isPresented, panModalPresentable == nil {
						let hostingController = UIHostingBottomSheetController(
							rootView: innerContent()
						)
						let panModalController = BottomSheetViewController<UIHostingBottomSheetController<InnerContent>>.init(
							rootController: hostingController,
							style: .scrollableWithHeader(title: "Header")
						)
						
						panModalController.onDidDismiss = {
							dismissPresentable()
						}
						
						panModalPresentable = panModalController
						
						topViewController.presentPanModal(panModalController)
					} else if !isPresented {
						dismissPresentable()
					}
				}
		}
	}
	
	// MARK: - Private methods
	
	private func dismissPresentable(_ completion: (() -> Void)? = nil) {
		DispatchQueue.main.async {
			guard let panModalPresentable else { return }
			
			panModalPresentable.dismiss(
				animated: UIApplication.shared.applicationState == .active,
				completion: {
					isPresented = false
					completion?()
				}
			)
			
			self.panModalPresentable = nil
		}
	}
}
