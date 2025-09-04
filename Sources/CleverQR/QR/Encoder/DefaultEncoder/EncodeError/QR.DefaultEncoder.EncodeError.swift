//  swiftlint:disable:this file_name
//
//  QRCoreImageEncoder.EncodeError.swift
//  CleverQR
//
//  Created by Nikita on 20.06.2024.
//

public extension QR.DefaultEncoder {
	enum EncodeError: Error {
		case unknown
		case cantProcessMatrixWithIncorrectDimensions
	}
}
