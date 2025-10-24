//
//  ContentView.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 20/10/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject var mpcManager: MPCManager
    
    init() {
        let username: String? = UserDefaults.standard.string(forKey: "username")
        _mpcManager = StateObject(wrappedValue: MPCManager(displayName: username ?? UIDevice.current.name))
    }
    
    var body: some View {
        TabView {
            Tab("Discover", systemImage: "globe") {
                DiscoverView()
                    .environmentObject(mpcManager)
            }
            Tab("Hike", systemImage: "mountain.2") {
                HikeView()
                    .environmentObject(mpcManager)
            }
        }
    }
}

#Preview {
    ContentView()
}
