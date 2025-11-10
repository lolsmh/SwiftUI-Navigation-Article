//
//  UIHostingBottomSheetController.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 10.11.2025.
//

import SwiftUI

open class UIHostingBottomSheetController<
	RootView: View
>: UIHostingController<RootView>, HeightCalculatableViewController {
	
	// MARK: - Open methods
	
	open override func viewDidLoad() {
		super.viewDidLoad()
		
		sizingOptions = .intrinsicContentSize
		
		contentHeight = calculateContentHeight()
	}
	
	open override func viewDidLayoutSubviews() {
		super.viewDidLayoutSubviews()
		
		contentHeight = calculateContentHeight()
	}
	
	// MARK: - Private methods
	
	private func calculateContentHeight() -> CGFloat {
		sizeThatFits(in: UIView.layoutFittingExpandedSize).height
	}
}
