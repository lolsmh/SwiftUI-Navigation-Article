//
//  UIPanGestureRecognizer+isOngoing.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//

import SwiftUI

public extension UIPanGestureRecognizer {
	
	// MARK: - Public properties
	
	var isOngoing: Bool {
		switch state {
		case .began,
			 .changed:
			true
			
		default:
			false
		}
	}
}
