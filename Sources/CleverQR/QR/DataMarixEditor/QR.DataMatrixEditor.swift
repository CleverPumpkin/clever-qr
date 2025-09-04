//  swiftlint:disable:this file_name
//
//  QR.DataMatrixEditor.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

// TODO: Rename and move this protocol to the QR namespace after TC swift version update
protocol QRDataMatrixEditor {
	func edit(_ matrix: QR.DataMatrix) throws -> QR.DataMatrix
}
