//  swiftlint:disable:this file_name
//
//  QR.DataMatrix.SearchSymbol.Position.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

public extension QR.DataMatrix.SearchSymbol {
	enum Position: Hashable, CaseIterable {
		case topLeft
		case topRight
		case bottomLeft
	}
}
