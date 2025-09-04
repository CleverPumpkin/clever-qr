//
//  DataMatrix.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

public extension QR {
	struct DataMatrix {
		
		// MARK: - Public properties
		
		public private(set) var flattenData: [Bool]
		public let width: Int
		public let height: Int
		
		// MARK: - Public methods
		
		public subscript(neighbor: Neighbor, at index: Index) -> Bool {
			let neighborIndex: Index
			
			switch neighbor {
			case .top:
				neighborIndex = .init(column: index.column, row: index.row - 1)
				
			case .left:
				neighborIndex = .init(column: index.column - 1, row: index.row)
				
			case .right:
				neighborIndex = .init(column: index.column + 1, row: index.row)
				
			case .bottom:
				neighborIndex = .init(column: index.column, row: index.row + 1)
				
			case .topLeft:
				neighborIndex = .init(column: index.column - 1, row: index.row - 1)
				
			case .topRight:
				neighborIndex = .init(column: index.column + 1, row: index.row - 1)
				
			case .bottomLeft:
				neighborIndex = .init(column: index.column - 1, row: index.row + 1)
				
			case .bottomRight:
				neighborIndex = .init(column: index.column + 1, row: index.row + 1)
			}
			
			guard indices.contains(neighborIndex) else {
				return false
			}
			
			return self[neighborIndex]
		}
	}
}

// MARK: - Conveninece

public extension QR.DataMatrix {
	
	// MARK: - Public methods
	
	func searchSymbol(for position: SearchSymbol.Position) -> SearchSymbol? {
		let symbolSideWithFramePadding: Int = .constants.standardSearchSymbolSide + .constants.standardFramePadding
		
		guard
			width > symbolSideWithFramePadding,
			height > symbolSideWithFramePadding
		else {
			return nil
		}
		
		let origin: Index
		
		switch position {
		case .topLeft:
			origin = .init(
				column: .constants.standardFramePadding,
				row: .constants.standardFramePadding
			)
			
		case .topRight:
			origin = .init(
				column: width - symbolSideWithFramePadding,
				row: .constants.standardFramePadding
			)
			
		case .bottomLeft:
			origin = .init(
				column: .constants.standardFramePadding,
				row: height - symbolSideWithFramePadding
			)
		}
		
		return .init(
			origin: origin,
			position: position,
			outerFrameThickness: .constants.standardSearchSymbolFrameThickness,
			innerGapSize: .constants.standardSearchSymbolInnerGap,
			sideSize: .constants.standardSearchSymbolSide
		)
	}
}

// MARK: - Collection

extension QR.DataMatrix: MutableCollection {
	
	// MARK: - Public properties
	
	public var startIndex: Index {
		Index(column: .zero, row: .zero)
	}
	
	public var endIndex: Index {
		Index(column: .zero, row: height)
	}
	
	// MARK: - Internal methods
	
	public subscript(position: Index) -> Bool {
		get {
			flattenData[position.row * width + position.column]
		}
		set(newValue) {
			flattenData[position.row * width + position.column] = newValue
		}
	}
	
	public func index(after i: Index) -> Index {
		if i.column == width - 1 {
			return Index(column: .zero, row: i.row + 1)
		}

		return Index(column: i.column + 1, row: i.row)
	}
}

// MARK: - Constants

private extension Int.constants {
	static let standardSearchSymbolFrameThickness: ParentType = 1
	static let standardSearchSymbolSide: ParentType = 7
	static let standardSearchSymbolInnerGap: ParentType = 1
	static let standardFramePadding: ParentType = 1
}
