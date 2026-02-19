//
//  ManualLayoutTableViewController.swift
//  SidebarAnimationTest
//

import UIKit
import SwiftUI

final class ManualLayoutTableViewController: UIViewController {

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
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.frame = view.bounds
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
