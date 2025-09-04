//  swiftlint:disable:this file_name
//
//  QREncoder.swift
//  CleverQR
//
//  Created by Nikita on 20.06.2024.
//

import Foundation

// MARK: - Interface

public protocol QREncoder: Sendable {
	func encode(_ entry: QR.Entry) throws -> QR.VectorData
}

// MARK: - Convenience

public extension QREncoder {
	
	// MARK: - Public methods
	
	@available(macOS 10.15, *)
	func encode(_ entry: QR.Entry) async throws -> QR.VectorData {
		let task = Task {
			try encode(entry)
		}
		
		return try await task.value
	}
}
