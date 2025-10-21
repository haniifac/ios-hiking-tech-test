//
//  ContentView.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 20/10/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Discover", systemImage: "globe") {
                DiscoverView()
            }
            Tab("Hike", systemImage: "mountain.2") {
                HikeView()
            }
        }
    }
}

#Preview {
    ContentView()
}
