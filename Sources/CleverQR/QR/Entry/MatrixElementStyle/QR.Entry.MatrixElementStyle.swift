//
//  QR.Entry.MatrixElementStyle.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

public extension QR.Entry {
	enum MatrixElementStyle: @unchecked Sendable {
		
		// MARK: - Public typealiases
		
		public typealias CustomFactory = (_ rect: QR.RectType, _ neighbors: Set<QR.DataMatrix.Neighbor>) -> QR.PathType
		
		case square
		case dots
		case rounded(relativeRadius: QR.FloatType)
		case custom(factory: CustomFactory)
	}
}

// MARK: - Default value

public extension QR.Entry.MatrixElementStyle {
	
	// MARK: - Private static properties
	
	static let `default`: Self = .square
	static let rounded: Self = .rounded(relativeRadius: 0.5)
}

// MARK: - Factory

extension QR.Entry.MatrixElementStyle {
	
	// MARK: - Internal methods
	
	func path(for rect: QR.RectType, neighbors: Set<QR.DataMatrix.Neighbor>) -> QR.PathType {
		switch self {
		case .square:
			return makeSquare(for: rect)
			
		case .dots:
			return makeDots(for: rect)
			
		case let .rounded(relativeRadius):
			return makeRounded(relativeRadius: relativeRadius, for: rect, neighbors: neighbors)
			
		case let .custom(factory):
			return factory(rect, neighbors)
		}
	}
	
	// MARK: - Private methods
	
	private func makeSquare(for rect: QR.RectType) -> QR.PathType {
		QR.PathType(
			rect: rect
		)
	}
	
	private func makeDots(for rect: QR.RectType) -> QR.PathType {
		QR.PathType(
			roundedRect: rect,
			cornerWidth: rect.width / 2,
			cornerHeight: rect.height / 2
		)
	}
	
	private func makeRounded(relativeRadius: QR.FloatType, for rect: QR.RectType, neighbors: Set<QR.DataMatrix.Neighbor>) -> QR.PathType {
		var cornersToRound: QR.RectCorner = .allCorners
		
		if neighbors.contains(.left) || neighbors.contains(.top) {
			cornersToRound.remove(.topLeft)
		}
		
		if neighbors.contains(.right) || neighbors.contains(.top) {
			cornersToRound.remove(.topRight)
		}
		
		if neighbors.contains(.left) || neighbors.contains(.bottom) {
			cornersToRound.remove(.bottomLeft)
		}
		
		if neighbors.contains(.right) || neighbors.contains(.bottom) {
			cornersToRound.remove(.bottomRight)
		}
		
		return QR.PathType(
			roundedRect: rect,
			byRoundingCorners: cornersToRound,
			cornerRadii: .init(
				width: relativeRadius * rect.width,
				height: relativeRadius * rect.height
			)
		)
	}
}
