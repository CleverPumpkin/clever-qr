//
//  QR.AffineTransform.swift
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

public extension QR {
	#if canImport(CoreGraphics)
	typealias AffineTransform = CGAffineTransform
	#else
	typealias AffineTransform = Silica.CGAffineTransform
	#endif
}

#if !canImport(CoreGraphics)
extension Silica.CGAffineTransform {
	
	// MARK: - Initialization
	
	init(translationX x: QR.FloatType, y: QR.FloatType) {
		self.init(a: 1, b: 0, c: 0, d: 1, tx: x, ty: y)
	}
}
#endif
