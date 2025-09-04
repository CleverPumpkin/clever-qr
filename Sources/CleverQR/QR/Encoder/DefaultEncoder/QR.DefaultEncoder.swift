//  swiftlint:disable:this file_name
//
//  QR.DefaultEncoder.swift
//  CleverQR
//
//  Created by Nikita on 20.06.2024.
//

import Foundation

public extension QR {
	struct DefaultEncoder: QREncoder {
		
		// MARK: - Private properties
		
		private let dataMatrixEncoder: QR.DataMatrixEncoder
		
		// MARK: - Initialization
		
		public init(dataMatrixEncoder: QR.DataMatrixEncoder) {
			self.dataMatrixEncoder = dataMatrixEncoder
		}
		
		// MARK: - Public methods
		
		public func encode(_ entry: QR.Entry) throws -> QR.VectorData {
			let initialMatrix = try dataMatrixEncoder.createMatrix(
				data: entry.data,
				errorCorrectionLevel: entry.errorCorrectionLevel
			)
			
			let editedMatrix = try entry.editors.reduce(initialMatrix) { previousMatrix, editor -> QR.DataMatrix in
				try editor.edit(previousMatrix)
			}
			
			var path = QR.PathType()
			
			let initialSize = QR.SizeType(
				width: editedMatrix.width,
				height: editedMatrix.height
			)
			
			let targetSize = QR.SizeType(
				width: entry.targetSideSize ?? initialSize.width,
				height: entry.targetSideSize ?? initialSize.height
			)
			
			let scale = QR.SizeType(
				width: targetSize.width / initialSize.width,
				height: targetSize.height / initialSize.height
			)
			
			zip(editedMatrix.indices, editedMatrix).forEach { index, element in
				guard element else {
					return
				}
				
				let elementRect = QR.RectType(
					x: QR.FloatType(index.column) * scale.width,
					y: QR.FloatType(index.row) * scale.height,
					width: scale.width,
					height: scale.height
				)
				
				let neighbors = QR.DataMatrix.Neighbor.allCases.filter { neighbor in
					editedMatrix[neighbor, at: index]
				}
				
				path.addPath(
					entry.matrixElementStyle.path(
						for: elementRect,
						neighbors: .init(neighbors)
					)
				)
			}
			
			try QR.DataMatrix.SearchSymbol.Position.allCases.forEach { position in
				guard let searchSymbol = editedMatrix.searchSymbol(for: position) else {
					throw EncodeError.cantProcessMatrixWithIncorrectDimensions
				}
				
				let searchSymbolSize = QR.SizeType(
					width: scale.width * QR.FloatType(searchSymbol.sideSize),
					height: scale.height * QR.FloatType(searchSymbol.sideSize)
				)
				
				let symbolPath = entry.searchSymbolStyle.path(
					for: searchSymbol,
					with: searchSymbolSize,
					scale: scale.width
				)
				
				let transform = QR.AffineTransform(
					translationX: scale.width * QR.FloatType(searchSymbol.origin.column),
					y: scale.height * QR.FloatType(searchSymbol.origin.row)
				)
				
				guard let transformedSymbol = symbolPath.copy(using: transform) else {
					throw EncodeError.unknown
				}
				
				path.addPath(
					transformedSymbol
				)
			}
			
			return .init(
				path: path,
				size: targetSize
			)
		}
	}
}
