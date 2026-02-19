//
//  SidebarHeaderView.swift
//  SidebarAnimationTest
//
//  Created by Igor Terletskyi on 19.02.2026.
//

import UIKit

final class SidebarHeaderView: UIView {

    // MARK: - Public (we'll animate these later)
    let element1 = SidebarHeaderItemView(title: "Element 1")
    let element2 = SidebarHeaderItemView(title: "Element 2 (Pinned)")
    let element3 = SidebarHeaderItemView(title: "Element 3")
    let element4 = SidebarHeaderItemView(title: "Element 4")
    let element5 = SidebarHeaderItemView(title: "Element 5")
    let search   = SidebarHeaderItemView(title: "Search")
    private(set) var currentHeight: CGFloat = 0

    // MARK: - Layout constants
    private let horizontalInset: CGFloat = 8
    private let verticalInset: CGFloat = 12
    private let spacing: CGFloat = 10
    private let itemHeight: CGFloat = 54

    var preferredHeight: CGFloat {
        verticalInset * 2 + itemHeight * 6 + spacing * 5
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .secondarySystemBackground

        element1.tintBackground = UIColor.systemRed
        element2.tintBackground = UIColor.systemBlue
        element3.tintBackground = UIColor.systemGreen
        element4.tintBackground = UIColor.systemOrange
        element5.tintBackground = UIColor.systemPurple
        search.tintBackground   = UIColor.systemTeal
        
        [element1, element2, element3, element4, element5, search].forEach { addSubview($0) }

        element2.isPinnedStyle = true

    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func layoutSubviews() {
        super.layoutSubviews()

        let w = bounds.width - horizontalInset * 2
        var y = verticalInset

        func layoutCollapsing(_ v: UIView) {
            let a = clamp01(v.alpha)
            let h = itemHeight * a
            v.frame = CGRect(x: horizontalInset, y: y, width: w, height: h)
            y += h
            y += spacing * a
        }

        layoutCollapsing(element1)

        element2.frame = CGRect(x: horizontalInset, y: y, width: w, height: itemHeight)
        y += itemHeight + spacing

        layoutCollapsing(element3)
        layoutCollapsing(element4)
        layoutCollapsing(element5)
        layoutCollapsing(search)

        bringSubviewToFront(element2)
    }
    
    func apply(_ state: HeaderPresentationState) {

        func applyTo(_ view: UIView, alpha: CGFloat, maxShift: CGFloat) {
            view.alpha = alpha
            let shift = (1 - alpha) * maxShift
            view.transform = CGAffineTransform(translationX: 0, y: -shift)
        }

        applyTo(element1, alpha: state.alphaByID[.e1] ?? 1, maxShift: 10)

        element2.alpha = 1
        element2.transform = .identity

        applyTo(element3, alpha: state.alphaByID[.e3] ?? 1, maxShift: 10)
        applyTo(element4, alpha: state.alphaByID[.e4] ?? 1, maxShift: 10)
        applyTo(element5, alpha: state.alphaByID[.e5] ?? 1, maxShift: 10)
        applyTo(search,   alpha: state.alphaByID[.search] ?? 0, maxShift: 6)

        bringSubviewToFront(element2)
        currentHeight = state.headerHeight
        setNeedsLayout()
        layoutIfNeeded()
    }
}

// MARK: - Item view
final class SidebarHeaderItemView: UIView {

    private let titleLabel = UILabel()

    var tintBackground: UIColor = .tertiarySystemBackground {
        didSet { updateStyle() }
    }

    var isPinnedStyle: Bool = false {
        didSet { updateStyle() }
    }

    init(title: String) {
        super.init(frame: .zero)

        layer.cornerRadius = 14
        layer.masksToBounds = true

        titleLabel.text = title
        titleLabel.textAlignment = .center
        titleLabel.font = .systemFont(ofSize: 16, weight: .bold)

        addSubview(titleLabel)
        updateStyle()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func layoutSubviews() {
        super.layoutSubviews()
        titleLabel.frame = bounds
    }

    private func updateStyle() {
        backgroundColor = tintBackground

        if isPinnedStyle {
            layer.borderWidth = 2
            layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.8).cgColor
        } else {
            layer.borderWidth = 0
            layer.borderColor = nil
        }

        titleLabel.textColor = .white
    }
}

