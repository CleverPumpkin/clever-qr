//
//  Generator.swift
//  CleverQR
//
//  Created by Nikita on 02.09.2025.
//

import Foundation
import CleverQR

struct Generator {
	
	// MARK: - Internal methods
	
	func run() throws {
		let qrEntry = try QR
			.text("Hello, world!")
			.errorCorrection(level: .high)
			.searchSymbol(
				style: .rounded(
					relativeRadius: 0.25
				)
			)
			.matrixElement(style: .rounded)
			.side(size: 512)
		
		let encoder = QR.DefaultEncoder(
			dataMatrixEncoder: QR.UniversalMatrixEncoder()
		)
		
		let vectorData = try encoder.encode(qrEntry)
		
		let rasterizer = QR.Rasterizer()
		
		let pngData = try rasterizer.render(
			vectorData: vectorData
		)
		
		FileManager.default.createFile(
			atPath: "output.png",
			contents: pngData
		)
	}
}

do {
	let generator = Generator()
	
	try generator.run()
} catch {
	print("Error", error)
}
