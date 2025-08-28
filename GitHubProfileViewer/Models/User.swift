//
//  User.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let login: String
    let avatarURL: String
    let name: String?
    let publicRepos: Int
    let followers: Int
    let following: Int
    let bio: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case login
        case avatarURL = "avatar_url"
        case name
        case publicRepos = "public_repos"
        case followers
        case following
        case bio
    }
}
