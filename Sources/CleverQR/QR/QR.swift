//
//  QR.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

import Foundation

public enum QR {
	
	// MARK: - Public static properties
	
	public static func url(_ url: URL) -> Entry {
		.init(data: url.dataRepresentation)
	}
	
	public static func data(_ data: Data) -> Entry {
		.init(data: data)
	}
	
	public static func text(_ text: String, encoding: String.Encoding = .utf8) throws -> Entry {
		guard let data = text.data(using: encoding) else {
			throw FactoryError.cantGetDataForGivenString
		}
		
		return .init(data: data)
	}
}
