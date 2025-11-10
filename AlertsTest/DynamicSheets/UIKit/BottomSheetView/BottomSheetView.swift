//
//  BottomSheetView.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//

import UIKit
import SnapKit

public final class BottomSheetView: UIView {
	
	// MARK: - Internal properties
	
	private(set) lazy var headerView = makeHeaderView()
	private(set) lazy var scrollView = makeScrollView()
	
	// MARK: - Public initialization
	
	public override init(frame: CGRect) {
		super.init(frame: frame)
		
		backgroundColor = .white
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	// MARK: - Internal methods
	
	func setupContent(
		style: ContentStyle,
		view: UIView
	) {
		switch style {
		case .custom:
			addSubview(view)
			view.snp.makeConstraints { make in
				make.edges.equalToSuperview()
			}
			
		case let .scrollableWithHeader(title):
			headerView.titleLabel.text = title
			
			addSubview(headerView)
			headerView.snp.makeConstraints { make in
				make.top.leading.trailing.equalToSuperview()
			}
			
			addSubview(scrollView)
			scrollView.snp.makeConstraints { make in
				make.top.equalTo(headerView.snp.bottom)
				make.bottom.leading.trailing.equalToSuperview()
			}
			
			scrollView.addSubview(view)
			view.snp.makeConstraints { make in
				make.edges.equalToSuperview()
				make.width.equalToSuperview()
			}
		}
	}
}

// MARK: - Factory

private extension BottomSheetView {
	
	// MARK: - Fileprivate methods
	
	func makeScrollView() -> UIScrollView {
		let scrollView = UIScrollView()
		
		return scrollView
	}
	
	func makeHeaderView() -> HeaderView {
		let headerView = HeaderView()
		
		return headerView
	}
}
