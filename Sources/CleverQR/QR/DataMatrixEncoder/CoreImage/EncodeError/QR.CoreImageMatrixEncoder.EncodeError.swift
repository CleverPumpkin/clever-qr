//
//  QR.CoreImageMatrixEncoder.EncodeError.swift
//  CleverQR
//
//  Created by Nikita on 02.09.2025.
//

#if canImport(CoreImage)

public extension QR.CoreImageMatrixEncoder {
	enum EncodeError: Error {
		case unknown
		case cantCreateFilter
		case cantRenderInitialDataMatrix
		case cantCreateGraphicsContext
	}
}

#endif
