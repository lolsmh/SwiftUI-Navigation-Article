//
//  synchronized.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 10.11.2025.
//

import Foundation

@discardableResult
public func synchronized<T>(_ lock: AnyObject, closure: () throws -> T) rethrows -> T {
	objc_sync_enter(lock)
	defer { objc_sync_exit(lock) }
	
	return try closure()
}
