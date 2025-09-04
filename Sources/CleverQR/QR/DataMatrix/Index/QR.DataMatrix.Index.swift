//
//  QR.DataMatrix.Index.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

public extension QR.DataMatrix {
	struct Index {
		
		// MARK: - Public properties
		
		public let column: Int
		public let row: Int
	}
}

// MARK: - Comparable

extension QR.DataMatrix.Index: Comparable {
	
	// MARK: - Public methods
	
	public static func < (lhs: Self, rhs: Self) -> Bool {
		if lhs.row < rhs.row {
			return true
		} else if lhs.row > rhs.row {
			return false
		} else {
			return lhs.column < rhs.column
		}
	}
}

// MARK: - Equtable

extension QR.DataMatrix.Index: Equatable { }
