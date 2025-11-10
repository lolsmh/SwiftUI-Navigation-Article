//
//  topViewController.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//

import SwiftUI

extension UIViewController {
	
	// MARK: - Internal properties
	
	var topViewController: UIViewController? {
		if let navigationController = self as? UINavigationController {
			return navigationController.visibleViewController?.topViewController
		}
		
		if let selectedViewController = (self as? UITabBarController)?.selectedViewController {
			return selectedViewController.topViewController
		}
		
		if let presentedViewController {
			return presentedViewController.topViewController
		}
		
		return self
	}
}
