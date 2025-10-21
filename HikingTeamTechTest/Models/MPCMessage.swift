//
//  MPCMessage.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 22/10/2025.
//

enum MMPCMessage: Codable {
    case text(String)
    case location(lat: Double, lon: Double)
}
