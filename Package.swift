// swift-tools-version:6.0
import PackageDescription

let package = Package(
	name: "CleverQR",
	platforms: [
		.iOS(.v15),
		.macOS(.v10_13)
	],
	products: [
		.library(
			name: "CleverQR",
			targets: ["CleverQR"]
		),
		.executable(
			name: "Generator",
			targets: ["Generator"]
		)
	],
	dependencies: [
		.package(
			url: "https://github.com/PureSwift/Silica.git",
			branch: "master"
		),
		.package(
			url: "https://github.com/fwcd/swift-qrcode-generator.git",
			exact: "2.0.2"
		)
	],
	targets: [
		.target(
			name: "CleverQR",
			dependencies: [
				.product(
					name: "Silica",
					package: "Silica",
					condition: .when(platforms: [.linux])
				),
				.product(
					name: "QRCodeGenerator",
					package: "swift-qrcode-generator"
				)
			],
			swiftSettings: []
		),
		.target(
			name: "Generator",
			dependencies: [
				.target(
					name: "CleverQR"
				)
			]
		)
	]
)

