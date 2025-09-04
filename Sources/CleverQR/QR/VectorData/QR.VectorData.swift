//
//  QR.VectorData.swift
//  UI
//
//  Created by Nikita on 24.06.2024.
//  Copyright © 2024 CleverPumpkin. All rights reserved.
//

public extension QR {
	struct VectorData: @unchecked Sendable {
		
		// MARK: - Public properties
		
		public let path: QR.PathType
		public let size: QR.SizeType
	}
}

// MARK: - Equatable

extension QR.VectorData: Equatable { }

// MARK: - Hashable

extension QR.VectorData: Hashable {
	
	// MARK: - Public methods
	
	public func hash(into hasher: inout Hasher) {
		hasher.combine(size.width)
		hasher.combine(size.height)
		hasher.combine(path)
	}
}
