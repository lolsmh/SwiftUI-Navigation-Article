//
//  HeightCalculatableViewController.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 10.11.2025.
//

import UIKit
import func ObjectiveC.objc_getAssociatedObject
import func ObjectiveC.objc_setAssociatedObject

@MainActor
public protocol HeightCalculatableViewController: UIViewController {
	typealias InvalidateContentHeightHandler = @MainActor @Sendable () -> Void
}

// MARK: - Convenience

@MainActor
public extension HeightCalculatableViewController {
	
	// MARK: - Public properties
	
	var contentHeight: CGFloat {
		get {
			synchronized(self) {
				guard
					let handler = objc_getAssociatedObject(
						self,
						&UInt8.contentHeightKey
					) as? CGFloat
				else {
					return .zero
				}
				
				return handler
			}
		}
		set {
			guard contentHeight != newValue else { return }
			
			synchronized(self) {
				objc_setAssociatedObject(
					self,
					&UInt8.contentHeightKey,
					newValue,
					.OBJC_ASSOCIATION_RETAIN_NONATOMIC
				)
				
				invalidateContentHeightHandler?()
			}
		}
	}
	
	// MARK: - Private properties
	
	private var invalidateContentHeightHandler: InvalidateContentHeightHandler? {
		get {
			synchronized(self) {
				guard
					let handler = objc_getAssociatedObject(
						self,
						&UInt8.invalidateContentHeightHandlerKey
					) as? InvalidateContentHeightHandler
				else {
					return nil
				}
				
				return handler
			}
		}
		set {
			synchronized(self) {
				objc_setAssociatedObject(
					self,
					&UInt8.invalidateContentHeightHandlerKey,
					newValue,
					.OBJC_ASSOCIATION_RETAIN_NONATOMIC
				)
			}
		}
	}
	
	// MARK: - Public methods
	
	func setInvalidateContentHeightHandler(_ handler: @escaping InvalidateContentHeightHandler) {
		invalidateContentHeightHandler = handler
	}
}

// MARK: - Constants

@MainActor
private extension UInt8 {
	static var invalidateContentHeightHandlerKey: UInt8 = 0
	static var contentHeightKey: UInt8 = 0
}
