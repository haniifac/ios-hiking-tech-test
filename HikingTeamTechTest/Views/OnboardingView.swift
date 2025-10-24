//
//  OnboardingView.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 23/10/2025.
//

import SwiftUI

struct OnboardingView: View {
    @AppStorage("username") var username = ""
    @AppStorage("hasCompleteOnboarding") var hasCompleteOnboarding: Bool = false
    
    @State private var usernameTF: String = ""
    
    var body: some View {
        Text("Fill you name")
        TextField("Jhon Doe", text: $usernameTF)
            .textFieldStyle(.roundedBorder)
            .padding(.horizontal, 20)
        Button{
            username = usernameTF
            hasCompleteOnboarding = true
        } label: {
            Text("Save Name")
                .padding()
                .foregroundStyle(.white)
                .background(Color.blue)
                .cornerRadius(10)
                .disabled(username.isEmpty)
        }
        .padding(.top)
    }
}

#Preview {
    OnboardingView()
}
