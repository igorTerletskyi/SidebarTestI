//
//  ManualLayoutTableViewController.swift
//  SidebarAnimationTest
//

import UIKit
import SwiftUI

final class ManualLayoutTableViewController: UIViewController {
    private let headerView = SidebarHeaderView()
    private let behavior = SidebarHeaderBehavior()
    private var frozenTopInset: CGFloat?

    private let tableView: UITableView = {
        let table = UITableView()
        table.bounces = true
        return table
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "UIKit manual layout"
        view.backgroundColor = .systemBackground
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = CellDataSource.rowHeight
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        view.addSubview(tableView)
        view.addSubview(headerView)
        
        let h = headerView.preferredHeight
        tableView.contentInset.top = h
        tableView.scrollIndicatorInsets.top = h
        headerView.apply(behavior.makeState(offsetY: 0))
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        tableView.frame = view.bounds

        let top = view.safeAreaInsets.top
        let height = headerView.currentHeight > 0
            ? headerView.currentHeight
            : headerView.preferredHeight

        headerView.frame = CGRect(
            x: 0,
            y: top,
            width: view.bounds.width,
            height: height
        )

        tableView.contentInset.top = height
        tableView.scrollIndicatorInsets.top = height
    }

}

// MARK: - UITableViewDataSource

extension ManualLayoutTableViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        CellDataSource.cellTitles.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        cell.textLabel?.text = CellDataSource.cellTitles[indexPath.row]
        return cell
    }
}

// MARK: - UITableViewDelegate

extension ManualLayoutTableViewController: UITableViewDelegate, UIScrollViewDelegate {
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        frozenTopInset = scrollView.contentInset.top
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let inset = frozenTopInset ?? scrollView.contentInset.top
        let adjustedOffsetY = scrollView.contentOffset.y + inset

        let state = behavior.makeState(offsetY: adjustedOffsetY)
        headerView.apply(state)

        let top = view.safeAreaInsets.top
        let newHeight = headerView.currentHeight > 0 ? headerView.currentHeight : headerView.preferredHeight
        headerView.frame = CGRect(x: 0, y: top, width: view.bounds.width, height: newHeight)
    }

    func scrollViewWillEndDragging(_ scrollView: UIScrollView,
                                   withVelocity velocity: CGPoint,
                                   targetContentOffset: UnsafeMutablePointer<CGPoint>) {
        let inset = frozenTopInset ?? scrollView.contentInset.top

        let currentAdjusted = scrollView.contentOffset.y + inset
        let targetAdjusted = behavior.targetOffsetY(currentOffsetY: currentAdjusted, velocityY: velocity.y)

        targetContentOffset.pointee.y = targetAdjusted - inset
    }
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        if !decelerate { applyFinalInsets(scrollView) }
    }

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        applyFinalInsets(scrollView)
    }
    
    private func applyFinalInsets(_ scrollView: UIScrollView) {
        frozenTopInset = nil

        let height = headerView.currentHeight > 0 ? headerView.currentHeight : headerView.preferredHeight
        scrollView.contentInset.top = height
        scrollView.scrollIndicatorInsets.top = height
    }
}

// MARK: - SwiftUI wrapper

struct ManualLayoutTableView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ManualLayoutTableViewController {
        ManualLayoutTableViewController()
    }

    func updateUIViewController(_ uiViewController: ManualLayoutTableViewController, context: Context) {}
}

#Preview {
    NavigationStack {
        ManualLayoutTableView()
    }
}
