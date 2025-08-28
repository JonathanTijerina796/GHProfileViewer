//
//  Repository.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import Foundation

// MARK: - Modelo para representar un repositorio de GitHub
struct Repository: Codable, Identifiable {
    let id: Int
    let name: String
    let description: String?
    let language: String?
    let fork: Bool
    
    // MARK: - Mapeo de nombres JSON → Swift
    // La API de GitHub usa snake_case, Swift usa camelCase
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case description
        case language
        case fork
    }
}
