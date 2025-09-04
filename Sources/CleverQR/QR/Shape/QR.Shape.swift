//  swiftlint:disable:this file_name
//
//  QR.Shape.swift
//  UI
//
//  Created by Nikita on 24.06.2024.
//  Copyright © 2024 CleverPumpkin. All rights reserved.
//

#if canImport(SwiftUI)

import CoreGraphics
import SwiftUI

public extension QR {
	
	@available(macOS 10.15, *)
	struct Shape: SwiftUI.Shape {
		
		// MARK: - Private properties
		
		private let vectorData: VectorData
		
		// MARK: - Initialization
		
		public init(vectorData: VectorData) {
			self.vectorData = vectorData
		}
		
		// MARK: - Public methods
		
		public func path(in rect: CGRect) -> Path {
			let ratio = CGSize(
				width: rect.width / vectorData.size.width,
				height: rect.height / vectorData.size.height
			)
			
			let scale = min(
				ratio.width,
				ratio.height
			)
			
			let translation = CGPoint(
				x: (rect.width / scale - vectorData.size.width) / 2,
				y: (rect.height / scale - vectorData.size.height) / 2
			)
			
			return Path(vectorData.path.cgPath)
				.applying(
					CGAffineTransform.identity
						.scaledBy(x: scale, y: scale)
						.translatedBy(x: translation.x, y: translation.y)
				)
		}
	}
}

#endif
