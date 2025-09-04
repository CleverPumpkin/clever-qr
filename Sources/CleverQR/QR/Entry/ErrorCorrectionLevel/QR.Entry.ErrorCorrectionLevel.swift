//
//  QREntry.ErrorCorrectionLevel.swift
//  CleverQR
//
//  Created by Nikita on 20.06.2024.
//

public extension QR.Entry {
	enum ErrorCorrectionLevel: String, Sendable {
		case low = "L"
		case medium = "M"
		case quartile = "Q"
		case high = "H"
	}
}

// MARK: - Default value

public extension QR.Entry.ErrorCorrectionLevel {
	
	// MARK: - Private static properties
	
	static let `default`: Self = .low
}
