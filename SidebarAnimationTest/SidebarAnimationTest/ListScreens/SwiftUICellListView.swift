//
//  SwiftUICellListView.swift
//  SidebarAnimationTest
//

import SwiftUI

struct SwiftUICellListView: View {
    var body: some View {
        List(Array(CellDataSource.cellTitles.enumerated()), id: \.offset) { _, title in
            Text(title)
                .frame(height: CellDataSource.rowHeight)
                .frame(maxHeight: CellDataSource.rowHeight)
                .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
        }
        .listStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        SwiftUICellListView()
    }
}
