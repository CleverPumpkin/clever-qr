//
//  QR.View.swift
//  UI
//
//  Created by Nikita on 24.06.2024.
//  Copyright © 2024 CleverPumpkin. All rights reserved.
//

#if canImport(SwiftUI)

import SwiftUI

public extension QR {
	
	@available(macOS 10.15, *)
	struct View: SwiftUI.View {
		
		// MARK: - Private properties
		
		private let vectorData: VectorData
		private let color: Color
		
		// MARK: - Initialization
		
		public init(
			vectorData: VectorData,
			color: Color
		) {
			self.vectorData = vectorData
			self.color = color
		}
		
		// MARK: - Body
		
		public var body: some SwiftUI.View {
			QR.Shape(vectorData: vectorData)
				.fill(
					color,
					style: FillStyle(
						eoFill: true
					)
				)
				.frame(
					minWidth: vectorData.size.width,
					minHeight: vectorData.size.height
				)
		}
	}
}

#endif
