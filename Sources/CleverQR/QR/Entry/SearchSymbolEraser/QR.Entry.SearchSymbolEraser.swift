//  swiftlint:disable:this file_name
//
//  QR.Entry.SearchSymbolEraser.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

extension QR.Entry {
	struct SearchSymbolEraser: QRDataMatrixEditor {
		
		// MARK: - Internal methods
		
		func edit(_ matrix: QR.DataMatrix) throws -> QR.DataMatrix {
			guard
				matrix.width > .constants.standardFindSymbolMatrixSide,
				matrix.height > .constants.standardFindSymbolMatrixSide
			else {
				throw QR.Entry.EditorError.matrixHasIncorrectDimensions
			}
			
			var editedMatrix = matrix
			
			for row in Int.zero...Int.constants.standardFindSymbolMatrixSide {
				for column in Int.zero...Int.constants.standardFindSymbolMatrixSide {
					let indexes: [QR.DataMatrix.Index] = [
						.init(
							column: column,
							row: row
						),
						.init(
							column: editedMatrix.width - column - 1,
							row: row
						),
						.init(
							column: column,
							row: editedMatrix.height - row - 1
						)
					]
					
					indexes.forEach { index in
						editedMatrix[index] = false
					}
				}
			}
			
			return editedMatrix
		}
	}
}

// MARK: - Constants

private extension Int.constants {
	static let standardFindSymbolMatrixSide = 7
}
