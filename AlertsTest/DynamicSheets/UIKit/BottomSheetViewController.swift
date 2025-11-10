//
//  BottomSheetViewController.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//

import SwiftUI
import SnapKit
import PanModal

public final class BottomSheetViewController<
	ViewController: HeightCalculatableViewController
>: UIBaseViewController<BottomSheetView>, UIScrollViewDelegate {
	
	// MARK: - Private properties
	
	private let rootController: ViewController
	private let style: BottomSheetView.ContentStyle
	private var currentContentHeight = CGFloat.zero
	
	// MARK: - Internal properties
	
	var onDidDismiss: (() -> Void)?
	
	// MARK: - Public initialization
	
	public init(rootController: ViewController, style: BottomSheetView.ContentStyle) {
		self.rootController = rootController
		self.style = style
		
		super.init(title: rootController.title)
	}
	
	@available(*, unavailable)
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	// MARK: - Private methods
	
	public override func setupUI() {
		super.setupUI()
		
		rootView.scrollView.delegate = self
		addChild(rootController)
		rootController.didMove(toParent: self)
		rootView.setupContent(style: style, view: rootController.view)
		
		setupPresentationDetentsIfNeeded()
	}
	
	public func scrollViewDidScroll(_ scrollView: UIScrollView) {
		let oldOpacity = rootView.headerView.separatorView.layer.opacity
		let newOpacity: Float = scrollView.contentOffset.y > .scrollViewTreshold ? 1 : .zero
		
		guard oldOpacity != newOpacity else {
			return
		}
		
		UIView.animate(withDuration: 0.2) { [weak self] in
			self?.rootView
				.headerView
				.separatorView
				.layer
				.opacity = newOpacity
		}
	}
	
	private func setupPresentationDetentsIfNeeded() {
		setupDetents(
			for: rootController
		)
		
		rootController.setInvalidateContentHeightHandler { [weak self] in
			guard let self else { return }
			
			setupDetents(
				for: rootController
			)
		}
	}
	
	private func setupDetents(
		for viewController: HeightCalculatableViewController
	) {
		let headerHeight = rootView.headerView.systemLayoutSizeFitting(
			UIView.layoutFittingCompressedSize
		).height
		
		let contentHeight = viewController.contentHeight
		
		let idealHeight = headerHeight + contentHeight
		
		let height = max(
			.zero,
			min(idealHeight, .maxBottomSheetHeight)
		)
		
		currentContentHeight = height
	}
}

// MARK: - PanModalPresentable

extension BottomSheetViewController: PanModalPresentable {
	public var panScrollable: UIScrollView? {
		rootView.scrollView
	}
	
	public var shortFormHeight: PanModalHeight {
		.contentHeight(currentContentHeight)
	}
	
	public func panModalDidDismiss() {
		onDidDismiss?()
	}
}

// MARK: - Constants

private extension CGFloat {
	
	// MARK: - Fileprivate static properties
	
	static let maxBottomSheetHeight: CGFloat = 600
	static let scrollViewTreshold: CGFloat = 30
}
