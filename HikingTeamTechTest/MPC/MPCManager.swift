//
//  MPCManager.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 21/10/2025.
//

import Foundation
import MultipeerConnectivity

extension String {
    static var serviceName = "hiking-app"
}

class MPCManager: NSObject, ObservableObject {
    private let serviceType: String = String.serviceName
    private let session: MCSession
    let myPeerId: MCPeerID = MCPeerID(displayName: UIDevice.current.name)
    let nearbyServiceAdvertiser: MCNearbyServiceAdvertiser
    let nearbyServiceBrowser: MCNearbyServiceBrowser
    
    @Published var nearbyPeers: [MCPeerID] = []
    @Published var connectedPeers: [MCPeerID] = []
    @Published var receivedInvite: Bool = false
    @Published var receivedInviteFrom: MCPeerID?
    @Published var invitationHandler: ((Bool, MCSession?) -> Void)?
    @Published var isAdvertising: Bool = false
    @Published var isBrowsing: Bool = false
    
    override init() {
        self.session = MCSession(peer: myPeerId, securityIdentity: nil, encryptionPreference: .none)
        self.nearbyServiceAdvertiser = MCNearbyServiceAdvertiser(peer: myPeerId, discoveryInfo: nil, serviceType: serviceType)
        self.nearbyServiceBrowser = MCNearbyServiceBrowser(peer: myPeerId, serviceType: serviceType)
        
        super.init()
        
        self.session.delegate = self
        self.nearbyServiceAdvertiser.delegate = self
        self.nearbyServiceBrowser.delegate = self
    }
    
    deinit {
        
    }
    
    func startAdvertising() {
        nearbyServiceAdvertiser.startAdvertisingPeer()
        self.isAdvertising = true
        print("Advertising started")
    }
    
    func stopAdvertising() {
        nearbyServiceAdvertiser.stopAdvertisingPeer()
        self.isAdvertising = false
        print("Advertising stopped")
    }
    
    func startBrowsing() {
        nearbyServiceBrowser.startBrowsingForPeers()
        self.isBrowsing = true
        print("Browser started")
    }
    
    func stopBrowsing() {
        nearbyServiceBrowser.stopBrowsingForPeers()
        self.isBrowsing = false
        print("Browser started")
    }
    
}

extension MPCManager: MCNearbyServiceBrowserDelegate {
    func browser(_ browser: MCNearbyServiceBrowser, foundPeer peerID: MCPeerID, withDiscoveryInfo info: [String : String]?) {
        print("Found peer: \(peerID.displayName)")
        if !self.nearbyPeers.contains(peerID) {
            self.nearbyPeers.append(peerID)
        }
    }
    
    func browser(_ browser: MCNearbyServiceBrowser, lostPeer peerID: MCPeerID) {
        guard let index = nearbyPeers.firstIndex(of: peerID) else { return }
        DispatchQueue.main.async {
            self.nearbyPeers.remove(at: index)
        }
    }
}

extension MPCManager: MCNearbyServiceAdvertiserDelegate {
    func advertiser(_ advertiser: MCNearbyServiceAdvertiser, didReceiveInvitationFromPeer peerID: MCPeerID, withContext context: Data?, invitationHandler: @escaping (Bool, MCSession?) -> Void) {
        DispatchQueue.main.async {
            self.receivedInvite = true
            self.receivedInviteFrom = peerID
            self.invitationHandler = invitationHandler
        }
    }
}

extension MPCManager: MCSessionDelegate {
    // handle session state change
    func session(_ session: MCSession, peer peerID: MCPeerID, didChange state: MCSessionState) {
        switch state {
        case .notConnected:
            self.connectedPeers.removeAll { $0 == peerID }
        case .connected:
            self.connectedPeers.append(peerID)
        case .connecting:
            break
        default :
            break
        }
    }
    
    // handle on when client receive data from someone
    func session(_ session: MCSession, didReceive data: Data, fromPeer peerID: MCPeerID) {
        
    }
    
    // handle on when client received streams of data
    func session(_ session: MCSession, didReceive stream: InputStream, withName streamName: String, fromPeer peerID: MCPeerID) {
        
    }
    
    // handle state when client start receiving data
    func session(_ session: MCSession, didStartReceivingResourceWithName resourceName: String, fromPeer peerID: MCPeerID, with progress: Progress) {
        
    }
    
    // handle state when client finish receiving data
    func session(_ session: MCSession, didFinishReceivingResourceWithName resourceName: String, fromPeer peerID: MCPeerID, at localURL: URL?, withError error: (any Error)?) {
        
    }
}
