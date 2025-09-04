//
//  QR.PathType.swift
//  CleverQR
//
//  Created by Nikita on 01.09.2025.
//

#if canImport(CoreGraphics)

import CoreGraphics

public extension QR {
	struct PathType: Hashable {
		
		// MARK: - Public properties
		
		public var cgPath: CGPath {
			cgMutablePath
		}
		
		// MARK: - Private properties
		
		private var cgMutablePath: CGMutablePath
		
		// MARK: - Initialization
		
		public init(
			roundedRect: QR.RectType,
			cornerWidth: QR.FloatType,
			cornerHeight: QR.FloatType
		) {
			cgMutablePath = CGMutablePath(
				roundedRect: roundedRect,
				cornerWidth: cornerWidth,
				cornerHeight: cornerHeight,
				transform: nil
			)
		}
		
		public init() {
			cgMutablePath = CGMutablePath()
		}
		
		public init(
			rect: QR.RectType
		) {
			cgMutablePath = CGMutablePath(
				rect: rect,
				transform: nil
			)
		}
		
		public init(
			roundedRect rect: QR.RectType,
			byRoundingCorners corners: QR.RectCorner,
			cornerRadii: QR.SizeType
		) {
			cgMutablePath = .makePath(
				roundedRect: rect,
				byRoundingCorners: corners,
				cornerRadii: cornerRadii
			)
		}
		
		private init(
			cgMutablePath: CGMutablePath
		) {
			self.cgMutablePath = cgMutablePath
		}
		
		// MARK: - Public methods
		
		public mutating func addPath(_ path: QR.PathType) {
			cgMutablePath.addPath(path.cgMutablePath)
		}
		
		public mutating func addRect(_ rect: QR.RectType) {
			cgMutablePath.addRect(rect)
		}
		
		public func copy(using transform: QR.AffineTransform) -> QR.PathType? {
			var transform = transform
			
			guard let scaledPath = cgMutablePath.copy(using: &transform)?.mutableCopy() else {
				return nil
			}
			
			return QR.PathType(cgMutablePath: scaledPath)
		}
	}
}

#else

import Silica

public extension QR {
	struct PathType: Hashable {
		
		// MARK: - Public properties
		
		public private(set) var silicaPath: Silica.CGPath
		
		// MARK: - Initialization
		
		public init(
			roundedRect: QR.RectType,
			cornerWidth: QR.FloatType,
			cornerHeight: QR.FloatType
		) {
			silicaPath = .makePath(
				roundedRect: roundedRect,
				byRoundingCorners: .allCorners,
				cornerRadii: .init(
					width: cornerWidth,
					height: cornerHeight
				)
			)
		}
		
		public init() {
			silicaPath = .init()
		}
		
		public init(
			rect: QR.RectType
		) {
			var path = Silica.CGPath()
			
			path.addRect(rect)
			
			silicaPath = path
		}
		
		public init(
			roundedRect rect: QR.RectType,
			byRoundingCorners corners: QR.RectCorner,
			cornerRadii: QR.SizeType
		) {
			silicaPath = .makePath(
				roundedRect: rect,
				byRoundingCorners: corners,
				cornerRadii: cornerRadii
			)
		}
		
		private init(
			elements: [Silica.CGPath.Element]
		) {
			silicaPath = .init(elements: elements)
		}
		
		// MARK: - Public methods
		
		public mutating func addPath(_ path: QR.PathType) {
			silicaPath.elements += path.silicaPath.elements
		}
		
		public mutating func addRect(_ rect: QR.RectType) {
			silicaPath.addRect(rect)
		}
		
		public func copy(using transform: QR.AffineTransform) -> QR.PathType? {
			let modifiedPathElements = silicaPath.elements.map { element -> Silica.CGPath.Element in
				switch element {
				case let .moveToPoint(point):
					return .moveToPoint(
						point.applying(transform)
					)
					
				case let .addLineToPoint(point):
					return .addLineToPoint(
						point.applying(transform)
					)
					
				case let .addQuadCurveToPoint(p1, p2):
					return .addQuadCurveToPoint(
						p1.applying(transform),
						p2.applying(transform)
					)
					
				case let .addCurveToPoint(p1, p2, p3):
					return .addCurveToPoint(
						p1.applying(transform),
						p2.applying(transform),
						p3.applying(transform)
					)
					
				case .closeSubpath:
					return .closeSubpath
				}
			}
			
			return QR.PathType(elements: modifiedPathElements)
		}
	}
}

extension Silica.CGPath: @retroactive Hashable {
	
	// MARK: - Public static methods
	
	public static func == (lhs: Silica.CGPath, rhs: Silica.CGPath) -> Bool {
		lhs.elements == rhs.elements
	}
	
	// MARK: - Public methods
	
	public func hash(into hasher: inout Hasher) {
		elements.hash(into: &hasher)
	}
}

extension Silica.CGPath.Element: @retroactive Equatable {
	
	// MARK: - Public static methods
	
	public static func == (lhs: PathElement, rhs: PathElement) -> Bool {
		switch (lhs, rhs) {
		case let (.moveToPoint(lp), .moveToPoint(rp)):
			return lp == rp
			
		case let (.addLineToPoint(lp), .addLineToPoint(rp)):
			return lp == rp
			
		case let (.addQuadCurveToPoint(lp1, lp2), .addQuadCurveToPoint(rp1, rp2)):
			return lp1 == rp1 && lp2 == rp2
			
		case let (.addCurveToPoint(lp1, lp2, lp3), .addCurveToPoint(rp1, rp2, rp3)):
			return lp1 == rp1 && lp2 == rp2 && lp3 == rp3
			
		case (.closeSubpath, .closeSubpath):
			return true
			
		default:
			return false
		}
	}
}

extension Silica.CGPath.Element: @retroactive Hashable {
	
	// MARK: - Public methods
	
	public func hash(into hasher: inout Hasher) {
		switch self {
		case let .moveToPoint(p):
			hasher.combine("moveToPoint")
			hasher.combine(p.x)
			hasher.combine(p.y)
			
		case let .addLineToPoint(p):
			hasher.combine("addLineToPoint")
			hasher.combine(p.x)
			hasher.combine(p.y)
			
		case let .addQuadCurveToPoint(p1, p2):
			hasher.combine("addQuadCurveToPoint")
			
			[p1, p2].forEach {
				hasher.combine($0.x)
				hasher.combine($0.y)
			}
			
		case let .addCurveToPoint(p1, p2, p3):
			hasher.combine("addCurveToPoint")
			
			[p1, p2, p3].forEach {
				hasher.combine($0.x)
				hasher.combine($0.y)
			}
			
		case .closeSubpath:
			hasher.combine("closeSubpath")
		}
	}
}

#endif
