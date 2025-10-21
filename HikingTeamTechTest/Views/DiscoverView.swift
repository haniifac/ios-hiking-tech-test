//
//  DiscoverView.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 21/10/2025.
//

import SwiftUI

struct DiscoverView: View {
    @StateObject private var mpcManager = MPCManager()
//    @State var displayNameTF: String = ""
    
    var body: some View {
        NavigationStack{
            VStack{
//                Text("Change Name")
//                TextField("Display Name", text: $displayNameTF)
//                    .padding(.horizontal, 20)
//                Button {
//                } label: {
//                    Text("Change Name")
//                }
                
                HStack{
                    Button() {
                        mpcManager.isBrowsing ? mpcManager.stopBrowsing() : mpcManager.startBrowsing()
                    } label: {
                        Text(mpcManager.isBrowsing ? "Stop Browsing" : "Start Browsing")
                            .foregroundStyle(.white)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                    
                    Button {
                        mpcManager.isAdvertising ? mpcManager.stopAdvertising() : mpcManager.startAdvertising()
                    } label: {
                        Text(mpcManager.isAdvertising ? "Stop Advertising" : "Start Advertising")
                            .foregroundStyle(.white)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                }
                
                Spacer()
                    .frame(height: 20)
                Text("Available Peers")
                List{
                    ForEach(mpcManager.nearbyPeers, id: \.self) { peer in
                        HStack{
                            Text(peer.displayName)
                            Spacer()
                            Button {
                                print("invite pressed")
                            } label: {
                                Text("Invite")
                                    .foregroundStyle(.white)
                                    .padding()
                                    .background(Color.blue)
                                    .cornerRadius(12)
                            }
                        }
                    }
                }
            }
            .navigationTitle(Text("Discover"))
        }
        .onDisappear {
            mpcManager.stopAdvertising()
            mpcManager.stopBrowsing()
        }
    }
}

#Preview {
    DiscoverView()
}
