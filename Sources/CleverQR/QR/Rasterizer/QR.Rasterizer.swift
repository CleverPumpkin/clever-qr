//
//  QR.Rasterizer.swift
//  CleverQR
//
//  Created by Nikita on 02.09.2025.
//

import Foundation

#if canImport(CoreGraphics) && canImport(CoreImage)

import CoreGraphics
import CoreImage

public extension QR {
	struct Rasterizer {
		
		// MARK: - Public types
		
		public enum RenderError: Error {
			case unknown
			case cantCreateCoreGraphicContext
			case cantCreatePNG
		}
		
		// MARK: - Private properties
		
		private let context = CIContext()
		
		// MARK: - Initialization
		
		public init() {
			/* no-op */
		}
		
		// MARK: - Public methods
		
		public func render(vectorData: QR.VectorData) throws -> Data {
			let width = Int(
				ceil(vectorData.size.width)
			)
			
			let height = Int(
				ceil(vectorData.size.height)
			)
			
			var rawMatrixData = Data(
				count: width * height
			)
			
			let cgContext = try rawMatrixData.withUnsafeMutableBytes { rawBufferPointer in
				guard let baseAddress = rawBufferPointer.baseAddress else {
					throw RenderError.unknown
				}
				
				let cgContext = CGContext(
					data: baseAddress,
					width: width,
					height: height,
					bitsPerComponent: 8,
					bytesPerRow: width,
					space: CGColorSpaceCreateDeviceGray(),
					bitmapInfo: .zero
				)
				
				guard let cgContext else {
					throw RenderError.cantCreateCoreGraphicContext
				}
				
				cgContext.scaleBy(
					x: 1,
					y: -1
				)
				
				cgContext.translateBy(
					x: .zero,
					y: -CGFloat(height)
				)
				
				cgContext.setFillColor(
					CGColor(
						gray: 1.0,
						alpha: 1.0
					)
				)
				
				cgContext.fill([
					CGRect(
						x: .zero,
						y: .zero,
						width: width,
						height: height
					)
				])
				
				cgContext.setFillColor(
					CGColor(
						gray: 0.0,
						alpha: 1.0
					)
				)
				
				cgContext.addPath(
					vectorData.path.cgPath
				)
				
				cgContext.fillPath(
					using: .evenOdd
				)
				
				return cgContext
			}
			
			guard let colorSpace = cgContext.colorSpace else {
				throw RenderError.unknown
			}
			
			let ciImage = CIImage(
				bitmapData: rawMatrixData,
				bytesPerRow: cgContext.bytesPerRow,
				size: .init(
					width: width,
					height: height
				),
				format: .R8,
				colorSpace: colorSpace
			)
			
			guard
				let outputColorSpace = CGColorSpace(
					name: CGColorSpace.sRGB
				),
				let jpegData = context.pngRepresentation(
					of: ciImage,
					format: .ABGR8,
					colorSpace: outputColorSpace
				)
			else {
				throw RenderError.cantCreatePNG
			}
			
			return jpegData
		}
	}
}

#else

import Silica
import Cairo

public extension QR {
	struct Rasterizer {
		
		// MARK: - Initialization
		
		public init() {
			/* no-op */
		}
		
		// MARK: - Public methods
		
		public func render(vectorData: QR.VectorData) throws -> Data {
			let width = Int(
				ceil(vectorData.size.width)
			)
			
			let height = Int(
				ceil(vectorData.size.height)
			)
			
			let surface = try Surface.Image(
				format: .rgb24,
				width: width,
				height: height
			)
			
			let silicaContext = try Silica.CGContext(
				surface: surface,
				size: .init(
					width: surface.width,
					height: surface.height
				)
			)
			
			silicaContext.saveGState()
			
			silicaContext.fillColor = .white
			
			silicaContext.addRect(
				CGRect(
					origin: .zero,
					size: silicaContext.size
				)
			)
			
			silicaContext.fillPath()
			
			silicaContext.restoreGState()
			
			silicaContext.fillColor = .black
			
			silicaContext.addPath(
				vectorData.path.silicaPath
			)
			
			silicaContext.fillPath(
				using: .evenOdd
			)
			
			return try surface.writePNG()
		}
	}
}

#endif
