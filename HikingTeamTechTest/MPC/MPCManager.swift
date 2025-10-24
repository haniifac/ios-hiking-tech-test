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
    let session: MCSession
    let myPeerId: MCPeerID
    let nearbyServiceAdvertiser: MCNearbyServiceAdvertiser
    let nearbyServiceBrowser: MCNearbyServiceBrowser
    
    @Published var sosCounter: Int = 0
    @Published var nearbyPeers: [MCPeerID] = []
    @Published var connectedPeers: [MCPeerID] = []
    @Published var receivedInvite: Bool = false
    @Published var receivedInviteFrom: MCPeerID?
    @Published var isAdvertising: Bool = false
    @Published var isBrowsing: Bool = false
    @Published var receivedSOS: Bool = false
    @Published var invitationHandler: ((Bool, MCSession?) -> Void)?
    
    init(displayName: String? = nil) {
        self.myPeerId = MCPeerID(displayName: displayName ?? UIDevice.current.name)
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
        self.nearbyPeers.removeAll()
        print("Browser started")
    }
    
    func send(_ data: MPCMessage) {
        guard !session.connectedPeers.isEmpty else {
            print("No connected peers right now...")
            return
        }
        
        do {
            let encodedData = try JSONEncoder().encode(data)
            try session.send(encodedData, toPeers: session.connectedPeers, with: .reliable)
            print("Sent message: \(data)")
        } catch {
            print("Failed to send message: \(error.localizedDescription)")
        }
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
    func advertiser(_ advertiser: MCNearbyServiceAdvertiser, didNotStartAdvertisingPeer error: any Error) {
        print("ServiceAdvertiser didNotStartAdvertisingPeer: \(String(describing: error))")
    }
    
    func advertiser(_ advertiser: MCNearbyServiceAdvertiser, didReceiveInvitationFromPeer peerID: MCPeerID, withContext context: Data?, invitationHandler: @escaping (Bool, MCSession?) -> Void) {
        DispatchQueue.main.async {
            self.receivedInvite = true
            self.receivedInviteFrom = peerID
            self.invitationHandler = invitationHandler
            
            // Timeout after 10 seconds safely
            DispatchQueue.main.asyncAfter(deadline: .now() + 10) { [weak self] in
                guard let self = self else { return }
                if self.receivedInvite && self.receivedInviteFrom == peerID {
                    print("Invitation from \(peerID.displayName) timed out.")
                    self.receivedInvite = false
                    self.receivedInviteFrom = nil
                    self.invitationHandler = nil
                }
            }
        }
    }
}

extension MPCManager: MCSessionDelegate {
    // handle session state change
    func session(_ session: MCSession, peer peerID: MCPeerID, didChange state: MCSessionState) {
        DispatchQueue.main.async{
            switch state {
            case .notConnected:
                self.connectedPeers.removeAll { $0 == peerID }
                print("disconnected with \(peerID.displayName)")
            case .connected:
                self.connectedPeers.append(peerID)
                print("connected with \(peerID.displayName)")
            case .connecting:
                print("Connecting with \(peerID.displayName)")
            default :
                break
            }
        }
    }
    
    // handle on when client receive data from peer(s)
    func session(_ session: MCSession, didReceive data: Data, fromPeer peerID: MCPeerID) {
        DispatchQueue.main.async {
            do {
                let rawData = try JSONDecoder().decode(MPCMessage.self, from: data)
                
                switch rawData {
                case .text(let text):
                    print("received text data: \(text)")
                case .location(let lat, let lon):
                    print("received location data: lat: \(lat), lon: \(lon)")
                case .sos(let from):
                    print("received SOS from \(from)")
                    self.sosCounter += 1
                }
            } catch {
                print("Failed to decode received data from peer: \(error.localizedDescription)")
            }
        }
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
