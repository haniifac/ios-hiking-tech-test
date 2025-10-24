//
//  HikeView.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 21/10/2025.
//

import SwiftUI

struct HikeView: View {
    @EnvironmentObject private var mpcManager: MPCManager
    
    var body: some View {
        NavigationStack{
            VStack{
                Text("Hike")
            }
            .navigationTitle(Text("Hike"))
        }
    }
}

#Preview {
    HikeView()
        .environmentObject(MPCManager(displayName: "Sample name"))
}
