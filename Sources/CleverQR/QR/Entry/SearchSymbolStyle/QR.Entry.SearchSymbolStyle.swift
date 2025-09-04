//
//  QREntry.SearchSymbolStyle.swift
//  CleverQR
//
//  Created by Nikita on 20.06.2024.
//

public extension QR.Entry {
	enum SearchSymbolStyle: @unchecked Sendable {
		
		// MARK: - Public typealiases
		
		public typealias CustomFactory = (_ outerRect: QR.RectType, _ innerGapRect: QR.RectType, _ innerRect: QR.RectType) -> QR.PathType
		
		case square
		case rounded(relativeRadius: QR.FloatType)
		case custom(factory: CustomFactory)
	}
}

// MARK: - Default value

public extension QR.Entry.SearchSymbolStyle {
	
	// MARK: - Private static properties
	
	static let `default`: Self = .square
	static let rounded: Self = .rounded(relativeRadius: 0.5)
}

// MARK: - Factory

extension QR.Entry.SearchSymbolStyle {
	
	// MARK: - Internal methods
	
	func path(for symbol: QR.DataMatrix.SearchSymbol, with size: QR.SizeType, scale: QR.FloatType) -> QR.PathType {
		let innerGapSize = QR.FloatType(symbol.innerGapSize) * scale
		let innerGapRectOrigin = QR.FloatType(symbol.outerFrameThickness) * scale
		let innerRectOrigin = innerGapRectOrigin + innerGapSize
		
		let outerRect = QR.RectType(
			origin: .zero,
			size: size
		)
		
		let innerGapRect = QR.RectType(
			x: innerGapRectOrigin,
			y: innerGapRectOrigin,
			width: size.width - 2 * innerGapRectOrigin,
			height: size.height - 2 * innerGapRectOrigin
		)
		
		let innerRect = QR.RectType(
			x: innerRectOrigin,
			y: innerRectOrigin,
			width: size.width - 2 * innerRectOrigin,
			height: size.height - 2 * innerRectOrigin
		)
		
		switch self {
		case .square:
			return makeSquare(
				outerRect: outerRect,
				innerGapRect: innerGapRect,
				innerRect: innerRect
			)
			
		case let .rounded(relativeRadius):
			return makeRounded(
				relativeRadius: relativeRadius,
				outerRect: outerRect,
				innerGapRect: innerGapRect,
				innerRect: innerRect
			)
			
		case let .custom(factory):
			return factory(
				outerRect,
				innerGapRect,
				innerRect
			)
		}
	}
	
	// MARK: - Private methods
	
	private func makeSquare(outerRect: QR.RectType, innerGapRect: QR.RectType, innerRect: QR.RectType) -> QR.PathType {
		var path = QR.PathType()
		
		path.addRect(
			outerRect
		)
		
		path.addRect(
			innerGapRect
		)
		
		path.addRect(
			innerRect
		)
		
		return path
	}
	
	private func makeRounded(relativeRadius: QR.FloatType, outerRect: QR.RectType, innerGapRect: QR.RectType, innerRect: QR.RectType) -> QR.PathType {
		var path = QR.PathType()
		
		let outerRadius = QR.SizeType(
			width: outerRect.width * relativeRadius,
			height: outerRect.height * relativeRadius
		)
		
		let innerGapRadius = QR.SizeType(
			width: outerRadius.width - (outerRect.width - innerGapRect.width) / 2,
			height: outerRadius.height - (outerRect.height - innerGapRect.height) / 2
		)
		
		let innerRadius = QR.SizeType(
			width: innerGapRadius.width - (innerGapRect.width - innerRect.width) / 2,
			height: innerGapRadius.height - (innerGapRect.height - innerRect.height) / 2
		)
		
		path.addPath(
			QR.PathType(
				roundedRect: outerRect,
				cornerWidth: outerRadius.width,
				cornerHeight: outerRadius.height
			)
		)
		
		path.addPath(
			QR.PathType(
				roundedRect: innerGapRect,
				cornerWidth: innerGapRadius.width,
				cornerHeight: innerGapRadius.height
			)
		)
		
		path.addPath(
			QR.PathType(
				roundedRect: innerRect,
				cornerWidth: innerRadius.width,
				cornerHeight: innerRadius.height
			)
		)
		
		return path
	}
}

// MARK: - Constants

private extension Int.constants {
	static let standardOuterFrameThickness: ParentType = 1
	static let standardInnerRectSide: ParentType = 3
}
