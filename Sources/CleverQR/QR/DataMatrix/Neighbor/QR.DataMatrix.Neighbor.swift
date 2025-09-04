//  swiftlint:disable:this file_name
//
//  QR.DataMatrix.Neighbor.swift
//  CleverQR
//
//  Created by Nikita on 21.06.2024.
//

//          │      │
//     TopL │ Top  │ TopR
//          │      │
//    ──────┼──────┼──────
//          │      │
//     Left │      │ Right
//          │      │
//    ──────┼──────┼──────
//          │      │
//     BotL │Bottom│ BotR
//          │      │

public extension QR.DataMatrix {
	enum Neighbor: Hashable, CaseIterable {
		case top
		case left
		case right
		case bottom
		case topLeft
		case topRight
		case bottomLeft
		case bottomRight
	}
}
