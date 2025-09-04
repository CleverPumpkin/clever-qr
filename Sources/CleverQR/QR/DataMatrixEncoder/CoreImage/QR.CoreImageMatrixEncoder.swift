//
//  QR.CoreImageMatrixEncoder.swift
//  CleverQR
//
//  Created by Nikita on 02.09.2025.
//

#if canImport(CoreImage)

@preconcurrency
import CoreImage

public extension QR {
	struct CoreImageMatrixEncoder: QR.DataMatrixEncoder {
		
		// MARK: - Private properties
		
		private let context = CIContext()
		
		// MARK: - Initialization
		
		public init() {
			/* no-op */
		}
		
		// MARK: - Public methods
		
		public func createMatrix(data: Data, errorCorrectionLevel: QR.Entry.ErrorCorrectionLevel) throws -> QR.DataMatrix {
			guard let filter = CIFilter(name: "CIQRCodeGenerator") else {
				throw EncodeError.cantCreateFilter
			}
			
			filter.setValue(data, forKey: "inputMessage")
			filter.setValue(errorCorrectionLevel.rawValue, forKey: "inputCorrectionLevel")
			
			guard
				let ciImage = filter.outputImage,
				let cgImage = context.createCGImage(ciImage, from: ciImage.extent)
			else {
				throw EncodeError.cantRenderInitialDataMatrix
			}
			
			var rawMatrixData = Data(count: cgImage.width * cgImage.height)
			
			try rawMatrixData.withUnsafeMutableBytes { rawBufferPointer in
				guard let baseAddress = rawBufferPointer.baseAddress else {
					throw EncodeError.unknown
				}
				
				let cgContext = CGContext(
					data: baseAddress,
					width: cgImage.width,
					height: cgImage.height,
					bitsPerComponent: 8,
					bytesPerRow: cgImage.width,
					space: CGColorSpaceCreateDeviceGray(),
					bitmapInfo: .zero
				)
				
				guard let cgContext else {
					throw EncodeError.cantCreateGraphicsContext
				}
				
				cgContext.draw(
					cgImage,
					in: CGRect(
						origin: .zero,
						size: CGSize(
							width: cgImage.width,
							height: cgImage.height
						)
					)
				)
			}
			
			return QR.DataMatrix(
				flattenData: rawMatrixData.map { $0 == .zero },
				width: cgImage.width,
				height: cgImage.height
			)
		}
	}
}

#endif
