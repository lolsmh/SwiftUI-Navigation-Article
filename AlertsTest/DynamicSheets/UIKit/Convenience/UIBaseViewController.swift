//
//  UIBaseViewController.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//

import UIKit

open class UIBaseViewController<RootView>: UIViewController where RootView: UIView {
	
	// MARK: - Public properties
	
	public var rootView: RootView {
		guard let rootView = view as? RootView else {
			assertionFailure("Wrong type of view")
			
			return RootView()
		}
		
		return rootView
	}
	
	// MARK: - Initialization
	
	public init(title: String? = nil) {
		super.init(nibName: nil, bundle: nil)
		
		self.title = title
	}
	
	@available(*, unavailable)
	public required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	// MARK: - Open methods
	
	open override func loadView() {
		view = RootView()
	}
	
	open override func viewDidLoad() {
		super.viewDidLoad()
		
		setupUI()
		bindUI()
	}
	
	open func setupUI() {
		/* no-op */
	}
	
	open func bindUI() {
		/* no-op */
	}
}

