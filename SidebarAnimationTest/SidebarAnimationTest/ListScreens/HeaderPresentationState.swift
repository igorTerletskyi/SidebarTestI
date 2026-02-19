//
//  HeaderPresentationState.swift
//  SidebarAnimationTest
//
//  Created by Igor Terletskyi on 19.02.2026.
//
import UIKit

enum HeaderMode {
    case collapsed
    case expanded
    case search
}

enum HeaderElementID: CaseIterable, Hashable {
    case e1, e2, e3, e4, e5, search
}

struct HeaderPresentationState: Equatable {
    var mode: HeaderMode
    var alphaByID: [HeaderElementID: CGFloat]
    var headerHeight: CGFloat

    static func make(mode: HeaderMode, headerHeight: CGFloat = 0) -> HeaderPresentationState {
        var dict: [HeaderElementID: CGFloat] = [:]
        HeaderElementID.allCases.forEach { dict[$0] = 0 }
        return .init(mode: mode, alphaByID: dict, headerHeight: headerHeight)
    }
}

@inline(__always)
func clamp01(_ x: CGFloat) -> CGFloat { min(max(x, 0), 1) }



