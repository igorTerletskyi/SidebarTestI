//
//  ContentView.swift
//  SidebarAnimationTest
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                NavigationLink("UIKit manual layout") {
                    ManualLayoutTableView()
                }
                NavigationLink("UIKit auto layout") {
                    AutoLayoutTableView()
                }
                NavigationLink("SwiftUI") {
                    SwiftUICellListView()
                }
            }
            .padding()
            .navigationTitle("Screens")
        }
    }
}

#Preview {
    ContentView()
}
