//
//  AutoLayoutTableViewController.swift
//  SidebarAnimationTest
//

import UIKit
import SwiftUI
// Test cooments
final class AutoLayoutTableViewController: UIViewController {

    private let tableView: UITableView = {
        let table = UITableView()
        table.bounces = true
        table.translatesAutoresizingMaskIntoConstraints = false
        return table
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "UIKit auto layout"
        view.backgroundColor = .systemBackground
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = CellDataSource.rowHeight
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}

// MARK: - UITableViewDataSource

extension AutoLayoutTableViewController: UITableViewDataSource {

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

extension AutoLayoutTableViewController: UITableViewDelegate, UIScrollViewDelegate {

}

// MARK: - SwiftUI wrapper

struct AutoLayoutTableView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> AutoLayoutTableViewController {
        AutoLayoutTableViewController()
    }

    func updateUIViewController(_ uiViewController: AutoLayoutTableViewController, context: Context) {}
}

#Preview {
    NavigationStack {
        AutoLayoutTableView()
    }
}
