//
//  BottomSheetView.HeaderView.swift
//  AlertsTest
//
//  Created by Даниил Апальков on 06.11.2025.
//


import UIKit
import SnapKit

public extension BottomSheetView {
	final class HeaderView: UIView {
		
		// MARK: - Internal properties
		
		private(set) lazy var separatorView = makeSeparatorView()
		
		// MARK: - Private properties
		
		private(set) lazy var titleLabel = makeTitleLabel()
		
		// MARK: - Initialization
		
		public override init(frame: CGRect) {
			super.init(frame: frame)
			
			backgroundColor = .white
			
			addSubview(titleLabel)
			titleLabel.snp.makeConstraints { make in
				make.top.bottom.equalToSuperview().inset(16)
				make.centerX.equalToSuperview()
			}
			
			addSubview(separatorView)
			separatorView.snp.makeConstraints { make in
				make.bottom.equalToSuperview()
				make.leading.trailing.equalToSuperview()
			}
		}
		
		required init?(coder: NSCoder) {
			fatalError("init(coder:) has not been implemented")
		}
	}
}

// MARK: - Factory

private extension BottomSheetView.HeaderView {
	
	// MARK: - Fileprivate methods
	
	func makeTitleLabel() -> UILabel {
		let label = UILabel()
		
		label.font = .systemFont(ofSize: 20, weight: .semibold)
		label.numberOfLines = 1
		label.textColor = .label
		
		return label
	}
	
	func makeSeparatorView() -> UIView {
		let separator = UIView()
		
		separator.snp.makeConstraints { make in
			make.height.equalTo(1)
		}
		
		separator.backgroundColor = .gray
		separator.layer.opacity = .zero
		
		return separator
	}
}
