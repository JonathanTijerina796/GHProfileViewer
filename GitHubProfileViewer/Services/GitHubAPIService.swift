//
//  GitHubAPIService.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import Foundation
//
//  GitHubAPIService.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import Foundation

// MARK: - Servicio para consumir la API de GitHub
class GitHubAPIService {
    // Singleton: una sola instancia en toda la app
    static let shared = GitHubAPIService()
    private init() {} // Nadie más puede crear instancias
    
    private let baseURL = "https://api.github.com"
    
    // MARK: - Obtener datos de un usuario
    func fetchUser(username: String) async throws -> User {
        
        guard let url = URL(string: "\(baseURL)/users/\(username)") else {
            throw URLError(.badURL)
        }
        
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
       
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
    
        let user = try JSONDecoder().decode(User.self, from: data)
        return user
    }
    
    // MARK: - Obtener repositorios de un usuario
    func fetchRepos(username: String) async throws -> [Repository] {
        guard let url = URL(string: "\(baseURL)/users/\(username)/repos") else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let repositories = try JSONDecoder().decode([Repository].self, from: data)
        return repositories
    }
    
    // MARK: - Obtener seguidores de un usuario
    func fetchFollowers(username: String) async throws -> [Follower] {
        guard let url = URL(string: "\(baseURL)/users/\(username)/followers") else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let followers = try JSONDecoder().decode([Follower].self, from: data)
        return followers
    }
}

