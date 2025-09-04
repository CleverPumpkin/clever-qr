//  swiftlint:disable:this file_name
//
//  QR.DataMatrix.SearchSymbol.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

public extension QR.DataMatrix {
	struct SearchSymbol {
		
		// MARK: - Public properties
		
		public let origin: QR.DataMatrix.Index
		public let position: Position
		public let outerFrameThickness: Int
		public let innerGapSize: Int
		public let sideSize: Int
	}
}
