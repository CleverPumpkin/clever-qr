//
//  QR.DataMatrixEncoder.swift
//  CleverQR
//
//  Created by Nikita on 02.09.2025.
//

import Foundation

public extension QR {
	protocol DataMatrixEncoder: Sendable {
		func createMatrix(
			data: Data,
			errorCorrectionLevel: QR.Entry.ErrorCorrectionLevel
		) throws -> QR.DataMatrix
	}
}
