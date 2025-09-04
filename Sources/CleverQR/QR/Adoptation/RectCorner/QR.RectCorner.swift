//
//  QR.RectCorner.swift
//  CleverQR
//
//  Created by Nikita on 01.09.2025.
//

public extension QR {
	struct RectCorner: OptionSet, Hashable, Sendable {
		
		// MARK: - Public static properties
		
		public static let topLeft = RectCorner(rawValue: 1 << 0)
		public static let topRight = RectCorner(rawValue: 1 << 1)
		public static let bottomLeft = RectCorner(rawValue: 1 << 2)
		public static let bottomRight = RectCorner(rawValue: 1 << 3)
		public static let allCorners = RectCorner(rawValue: ~0)
		
		// MARK: - Public properties
		
		public let rawValue: UInt
		
		// MARK: - Initialization
		
		public init(rawValue: UInt) {
			self.rawValue = rawValue
		}
	}
}
