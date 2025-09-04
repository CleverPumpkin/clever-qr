//
//  QR.UniversalMatrixEncoder.swift
//  CleverQR
//
//  Created by Nikita on 02.09.2025.
//

import Foundation
import QRCodeGenerator

public extension QR {
	struct UniversalMatrixEncoder: QR.DataMatrixEncoder {
		
		// MARK: - Initialization
		
		public init() {
			/* no-op */
		}
		
		// MARK: - Public methods
		
		public func createMatrix(data: Data, errorCorrectionLevel: QR.Entry.ErrorCorrectionLevel) throws -> QR.DataMatrix {
			let qr = try QRCode.encode(
				binary: Array(data),
				ecl: .init(
					errorCorrectionLevel: errorCorrectionLevel
				)
			)
			
			let extendedSize = qr.size + 2
			
			var flattenData: [[Bool]] = Array(
				repeating: Array(repeating: false, count: extendedSize),
				count: extendedSize
			)
			
			for x in 0..<qr.size {
				for y in 0..<qr.size {
					flattenData[y + 1][x + 1] = qr.getModule(x: x, y: y)
				}
			}
			
			return .init(
				flattenData: flattenData.flatMap { $0 },
				width: extendedSize,
				height: extendedSize
			)
		}
	}
}

// MARK: - Private extensions

private extension QRCodeECC {
	
	// MARK: - Initialization
	
	init(errorCorrectionLevel: QR.Entry.ErrorCorrectionLevel) {
		switch errorCorrectionLevel {
		case .low:
			self = .low
			
		case .medium:
			self = .medium
			
		case .quartile:
			self = .quartile
			
		case .high:
			self = .high
		}
	}
}
