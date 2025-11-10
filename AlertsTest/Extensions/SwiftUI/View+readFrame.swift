//
//  View+readFrame.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 05.11.2025.
//

import SwiftUI

extension View {
	
	// MARK: - Internal methods
	
	func readFrame(
		in coordinateSpace: some CoordinateSpaceProtocol = .local,
		onChange: @escaping (CGRect) -> Void
	) -> some View {
		background {
			GeometryReader { geometryProxy in
				Color.clear
					.preference(
						key: FramePreferenceKey.self,
						value: geometryProxy.frame(in: coordinateSpace)
					)
					.onPreferenceChange(
						FramePreferenceKey.self,
						perform: onChange
					)
			}
		}
	}
}

private struct FramePreferenceKey: PreferenceKey {
  static var defaultValue: CGRect = .zero

  static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
	  value = nextValue()
  }
}
