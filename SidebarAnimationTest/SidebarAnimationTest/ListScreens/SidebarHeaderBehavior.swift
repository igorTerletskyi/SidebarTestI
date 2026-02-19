//
//  SidebarHeaderBehavior.swift
//  SidebarAnimationTest
//
//  Created by Igor Terletskyi on 19.02.2026.
//

import UIKit

final class SidebarHeaderBehavior {

    private let verticalInset: CGFloat = 12
    private let spacing: CGFloat = 10
    private let itemHeight: CGFloat = 54

    private let phase1HideE3: CGFloat = 70
    private let phase2HideOthers: CGFloat = 210

    private let searchPullRange: CGFloat = 90

    // MARK: - Public

    func makeState(offsetY: CGFloat) -> HeaderPresentationState {
        if offsetY < 0 {
            return makeSearchState(offsetY: offsetY)
        } else {
            return makeCollapseState(offsetY: offsetY)
        }
    }

    func targetOffsetY(currentOffsetY: CGFloat, velocityY: CGFloat) -> CGFloat {
        if currentOffsetY < 0 {
            if abs(currentOffsetY) > searchPullRange * 0.55 || velocityY < -0.8 {
                return -searchPullRange
            } else {
                return 0
            }
        }

        let collapsedAnchor = phase1HideE3 + phase2HideOthers
        let p = clamp01(currentOffsetY / collapsedAnchor)

        if velocityY > 0.8 { return collapsedAnchor }
        if velocityY < -0.8 { return 0 }

        return (p > 0.5) ? collapsedAnchor : 0
    }

    // MARK: - Private

    private func makeSearchState(offsetY: CGFloat) -> HeaderPresentationState {
        let pull = min(abs(offsetY), searchPullRange)
        let sp = pull / searchPullRange // 0...1

        var s = HeaderPresentationState.make(mode: .search)

        s.alphaByID[.e1] = 1
        s.alphaByID[.e2] = 1
        s.alphaByID[.e3] = 1
        s.alphaByID[.e4] = 1
        s.alphaByID[.e5] = 1
        s.alphaByID[.search] = sp
        s.headerHeight = computeHeaderHeight(for: s)

        return s
    }

    private func makeCollapseState(offsetY: CGFloat) -> HeaderPresentationState {
        let collapsedAnchor = phase1HideE3 + phase2HideOthers

        var s = HeaderPresentationState.make(mode: .expanded)
        s.alphaByID[.e1] = 1
        s.alphaByID[.e2] = 1
        s.alphaByID[.e3] = 1
        s.alphaByID[.e4] = 1
        s.alphaByID[.e5] = 1
        s.alphaByID[.search] = 0

        if offsetY >= collapsedAnchor {
            s.mode = .collapsed
            s.alphaByID[.e1] = 0
            s.alphaByID[.e3] = 0
            s.alphaByID[.e4] = 0
            s.alphaByID[.e5] = 0
            s.alphaByID[.search] = 0
            s.alphaByID[.e2] = 1
            s.headerHeight = computeHeaderHeight(for: s)
            return s
        }

        let t3 = clamp01(offsetY / phase1HideE3)
        s.alphaByID[.e3] = 1 - t3

        let after1 = max(0, offsetY - phase1HideE3)
        let t = clamp01(after1 / phase2HideOthers)

        let seg: CGFloat = 1.0 / 3.0
        s.alphaByID[.e1] = 1 - localProgress(t, start: 0*seg, end: 1*seg)
        s.alphaByID[.e4] = 1 - localProgress(t, start: 1*seg, end: 2*seg)
        s.alphaByID[.e5] = 1 - localProgress(t, start: 2*seg, end: 3*seg)

        s.alphaByID[.e2] = 1
        s.headerHeight = computeHeaderHeight(for: s)
        return s
    }

    private func localProgress(_ t: CGFloat, start: CGFloat, end: CGFloat) -> CGFloat {
        guard end > start else { return 1 }
        if t <= start { return 0 }
        if t >= end { return 1 }
        return (t - start) / (end - start)
    }
    
    private func computeHeaderHeight(for s: HeaderPresentationState) -> CGFloat {
        let a1 = s.alphaByID[.e1] ?? 0
        let a2: CGFloat = 1
        let a3 = s.alphaByID[.e3] ?? 0
        let a4 = s.alphaByID[.e4] ?? 0
        let a5 = s.alphaByID[.e5] ?? 0
        let aS = s.alphaByID[.search] ?? 0

        let alphas: [CGFloat] = [a1, a2, a3, a4, a5, aS]

        let itemsHeight = alphas.reduce(0) { $0 + itemHeight * $1 }

        let avgVisible = alphas.reduce(0, +) / CGFloat(alphas.count)
        let spacesCount = max(0, alphas.count - 1)
        let spacesHeight = CGFloat(spacesCount) * spacing * avgVisible

        return verticalInset * 2 + itemsHeight + spacesHeight
    }
}
