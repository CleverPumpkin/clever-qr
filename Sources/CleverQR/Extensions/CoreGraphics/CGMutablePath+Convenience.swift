//
//  CGMutablePath+Convenience.swift
//  CleverQR
//
//  Created by Nikita on 01.09.2025.
//

import Foundation

#if canImport(CoreGraphics)

import CoreGraphics

#else

import Silica

#endif

extension QR {
	protocol PathImplementation {
		
		// MARK: - Initialization
		
		static func createEmpty() -> Self
		
		// MARK: - Methods
		
		mutating func move(
			to point: QR.PointType
		)
		
		mutating func addLine(
			to point: QR.PointType
		)
		
		mutating func addCurve(
			to point: QR.PointType,
			control1: QR.PointType,
			control2: QR.PointType
		)
		
		mutating func closeSubpath()
	}
}

// MARK: - Default implementation

extension QR.PathImplementation {
	
	// MARK: - Internal static methods
	
	static func makePath(
		roundedRect rect: QR.RectType,
		byRoundingCorners corners: QR.RectCorner,
		cornerRadii: QR.SizeType
	) -> Self {
		var path = Self.createEmpty()
		
		let normalizedRadii = QR.SizeType(
			width: max(0, min(cornerRadii.width, rect.width / 2)),
			height: max(0, min(cornerRadii.height, rect.height / 2))
		)
		
		let kappa: CGFloat = 0.5522847498307936 // ~= (4/3)(sqrt(2)-1)
		
		let kappaCorrectedRadii = QR.SizeType(
			width: kappa * normalizedRadii.width,
			height: kappa * normalizedRadii.height
		)
		
		let minX = rect.minX
		let maxX = rect.maxX
		let minY = rect.minY
		let maxY = rect.maxY
		
		let topLeftCorner = QR.PointType(
			x: minX,
			y: minY
		)
		
		let topRightCorner = QR.PointType(
			x: maxX,
			y: minY
		)
		
		let bottomRightCorner = QR.PointType(
			x: maxX,
			y: maxY
		)
		
		let bottomLeftCorner = QR.PointType(
			x: minX,
			y: maxY
		)
		
		if corners.contains(.topLeft) {
			path.move(
				to: QR.PointType(
					x: minX + kappaCorrectedRadii.width,
					y: minY
				)
			)
		} else {
			path.move(
				to: topLeftCorner
			)
		}
		
		if corners.contains(.topRight) {
			path.addLine(
				to: QR.PointType(
					x: maxX - normalizedRadii.width,
					y: minY
				)
			)
			
			path.addCurve(
				to: QR.PointType(
					x: maxX,
					y: minY + normalizedRadii.height
				),
				control1: QR.PointType(
					x: maxX - normalizedRadii.width + kappaCorrectedRadii.width,
					y: minY
				),
				control2: QR.PointType(
					x: maxX,
					y: minY + normalizedRadii.height - kappaCorrectedRadii.height
				)
			)
		} else {
			path.addLine(to: topRightCorner)
		}
		
		if corners.contains(.bottomRight) {
			path.addLine(
				to: QR.PointType(
					x: maxX,
					y: maxY - normalizedRadii.height
				)
			)
			
			path.addCurve(
				to: QR.PointType(
					x: maxX - normalizedRadii.width,
					y: maxY
				),
				control1: QR.PointType(
					x: maxX,
					y: maxY - normalizedRadii.height + kappaCorrectedRadii.height
				),
				control2: QR.PointType(
					x: maxX - normalizedRadii.width + kappaCorrectedRadii.width,
					y: maxY
				)
			)
		} else {
			path.addLine(to: bottomRightCorner)
		}
		
		if corners.contains(.bottomLeft) {
			path.addLine(
				to: QR.PointType(
					x: minX + normalizedRadii.width,
					y: maxY
				)
			)
			
			path.addCurve(
				to: QR.PointType(
					x: minX,
					y: maxY - normalizedRadii.height
				),
				control1: QR.PointType(
					x: minX + normalizedRadii.width - kappaCorrectedRadii.width,
					y: maxY
				),
				control2: QR.PointType(
					x: minX,
					y: maxY - normalizedRadii.height + kappaCorrectedRadii.height
				)
			)
		} else {
			path.addLine(to: bottomLeftCorner)
		}
		
		if corners.contains(.topLeft) {
			path.addLine(
				to: QR.PointType(
					x: minX,
					y: minY + normalizedRadii.height
				)
			)
			
			path.addCurve(
				to: QR.PointType(
					x: minX + normalizedRadii.width,
					y: minY
				),
				control1: QR.PointType(
					x: minX,
					y: minY + normalizedRadii.height - kappaCorrectedRadii.height
				),
				control2: QR.PointType(
					x: minX + normalizedRadii.width - kappaCorrectedRadii.width,
					y: minY
				)
			)
		} else {
			path.addLine(to: topLeftCorner)
		}
		
		path.closeSubpath()
		
		return path
	}
}

#if canImport(CoreGraphics)

extension CGMutablePath: QR.PathImplementation {
	
	// MARK: - Internal static methods
	
	static func createEmpty() -> Self {
		Self()
	}
	
	// MARK: - Internal methods
	
	func move(to point: QR.PointType) {
		move(to: point, transform: .identity)
	}
	
	func addLine(to point: QR.PointType) {
		addLine(to: point, transform: .identity)
	}
	
	func addCurve(to point: QR.PointType, control1: QR.PointType, control2: QR.PointType) {
		addCurve(to: point, control1: control1, control2: control2, transform: .identity)
	}
}

#else

extension Silica.CGPath: QR.PathImplementation {
	
	// MARK: - Internal static methods
	
	static func createEmpty() -> Self {
		Self(elements: [])
	}
}

#endif
