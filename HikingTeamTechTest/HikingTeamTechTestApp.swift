//
//  HikingTeamTechTestApp.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 20/10/2025.
//

import SwiftUI

@main
struct HikingTeamTechTestApp: App {
    @AppStorage("hasCompleteOnboarding") var hasCompleteOnboarding: Bool = false
    
    var body: some Scene {
        WindowGroup {
            if !hasCompleteOnboarding {
                OnboardingView()
            } else {
                ContentView()
            }
        }
    }
}
