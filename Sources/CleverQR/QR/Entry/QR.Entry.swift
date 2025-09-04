//
//  QREntry.swift
//  CleverQR
//
//  Created by Nikita on 20.06.2024.
//

import Foundation

public extension QR {
	struct Entry: Sendable {
		
		// MARK: - Internal properties
		
		let data: Data
		
		private(set) var errorCorrectionLevel: ErrorCorrectionLevel = .default
		private(set) var searchSymbolStyle: SearchSymbolStyle = .default
		private(set) var matrixElementStyle: MatrixElementStyle = .default
		private(set) var targetSideSize: QR.FloatType?
		
		// MARK: - Initialization
		
		public init(data: Data) {
			self.data = data
		}
		
		// MARK: - Private methods
		
		private func edited(_ editor: (_ entry: inout Self) -> Void) -> Self {
			var copy = self
			
			editor(&copy)
			
			return copy
		}
	}
}

// MARK: - Factory

public extension QR.Entry {
	
	// MARK: - Public methods
	
	@discardableResult
	func errorCorrection(level: ErrorCorrectionLevel) -> Self {
		edited {
			$0.errorCorrectionLevel = level
		}
	}
	
	@discardableResult
	func searchSymbol(style: SearchSymbolStyle) -> Self {
		edited {
			$0.searchSymbolStyle = style
		}
	}
	
	@discardableResult
	func matrixElement(style: MatrixElementStyle) -> Self {
		edited {
			$0.matrixElementStyle = style
		}
	}
	
	@discardableResult
	func side(size: QR.FloatType) -> Self {
		edited {
			$0.targetSideSize = size
		}
	}
}

// MARK: - Convenience

extension QR.Entry {
	
	// MARK: - Internal properties
	
	var editors: [QRDataMatrixEditor] {
		[
			SearchSymbolEraser()
		]
	}
}
