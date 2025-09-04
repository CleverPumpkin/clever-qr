//  swiftlint:disable:this file_name
//
//  QR.ConstructError.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

public extension QR {
	enum FactoryError: Error {
		case cantGetDataForGivenString
	}
}
