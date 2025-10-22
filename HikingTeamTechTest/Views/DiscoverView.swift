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
                }.padding(.vertical, 10)
                
                HStack{
                    Button{
                        let data = "SOS"
                        mpcManager.send(.text(data))
                    } label: {
                        Text("Send SOS")
                            .foregroundStyle(.white)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(12)
                    }
                    
                    Button{
                        let data: Location = Location(lat: 32.6514, lon: -161.4333)
                        mpcManager.send(.location(lat: data.lat, lon: data.lon))
                    } label: {
                        Text("Send Location")
                            .foregroundStyle(.white)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(12)
                    }
                }
                
                Spacer()
                    .frame(height: 30)
                Text("Connected Peers: \(mpcManager.connectedPeers.count)")
                Text("Available Peers")
                List{
                    ForEach(mpcManager.nearbyPeers, id: \.self) { peer in
                        HStack{
                            Text(peer.displayName)
                            Spacer()
                            Button {
                                print("invitation sent to \(peer.displayName)")
                                mpcManager.nearbyServiceBrowser.invitePeer(peer, to: mpcManager.session, withContext: nil, timeout: 10)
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
                .alert("Received Invititation from \(mpcManager.receivedInviteFrom?.displayName ?? "Unknown")", isPresented: $mpcManager.receivedInvite){
                    Button("Decline"){
                        if let invitationHandler = mpcManager.invitationHandler {
                            invitationHandler(false, nil)
                            print("Invitation declined")
                        }
                    }
                    
                    Button("Accept"){
                        if let invitationHandler = mpcManager.invitationHandler {
                            invitationHandler(true, mpcManager.session)
                            print("Invitation accepted")
                        }
                    }
                    .fontWeight(.bold)
                }
                
            }
            .navigationTitle(Text("Discover"))
        }
//        .onDisappear {
//            mpcManager.stopAdvertising()
//            mpcManager.stopBrowsing()
//        }
    }
}

#Preview {
    DiscoverView()
}
