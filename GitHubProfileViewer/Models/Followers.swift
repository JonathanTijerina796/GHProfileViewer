//
//  Follower.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import Foundation

// MARK: - Modelo para representar un seguidor de GitHub
struct Follower: Codable, Identifiable {
    let id: Int                    // ID único del seguidor
    let login: String
    let avatarURL: String
    
    // MARK: - Mapeo JSON → Swift
    enum CodingKeys: String, CodingKey {
        case id
        case login
        case avatarURL = "avatar_url"  // GitHub envía "avatar_url", Swift usa "avatarURL"
    }
}

