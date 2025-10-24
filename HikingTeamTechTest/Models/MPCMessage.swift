//
//  MPCMessage.swift
//  HikingTeamTechTest
//
//  Created by Haniif Ahmad C on 22/10/2025.
//

// Documentation
// https://developer.apple.com/documentation/foundation/encoding-and-decoding-custom-types
// https://developer.apple.com/documentation/swift/codable

enum MPCMessage: Codable {
    case text(String)
    case location(lat: Double, lon: Double)
    case sos(String)
    
    enum CodingKeys: String, CodingKey {
        case type, payload
    }
    
    enum MessageType: String, Codable {
        case text
        case location
        case sos
    }
    
    // Custom encoder from Encodable.
    // so JSONEncoder will call this to handle which MPCMessage type do it need to select to encode
    // Docs: https://developer.apple.com/documentation/swift/encodable
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        switch self {
        case .text(let msg):
            try container.encode(MessageType.text, forKey: .type) // set the key type as text type
            try container.encode(msg, forKey: .payload) // this is the payload, so i set the key .payload and the value is msg
            print("encoded to text")
            
        case .location(let lat, let lon):
            try container.encode(MessageType.location, forKey: .type)
            try container.encode(Location(lat: lat, lon: lon), forKey: .payload)
            print("encoded to location")
            
        case .sos(let from):
            try container.encode(MessageType.sos, forKey: .type)
            try container.encode(from, forKey: .payload)
        }
    }
    
    // Custom decoder from Decodable, need to implement in order to conform Decodable
    // Docs: https://developer.apple.com/documentation/swift/decodable
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(MessageType.self, forKey: .type)
        
        switch type {
        case .text:
            let payload = try container.decode(String.self, forKey: .payload)
            self = .text(payload)
        case .location:
            let payload = try container.decode([String: Double].self, forKey: .payload)
            guard let lat = payload["lat"], let lon = payload["lon"] else {
                throw DecodingError.dataCorrupted(.init(codingPath: [CodingKeys.payload], debugDescription: "Invalid location payload"))
            }
            self = .location(lat: lat, lon: lon)
        case .sos:
            let payload = try container.decode(String.self, forKey: .payload)
            self = .sos(payload)
        }
    }
}
