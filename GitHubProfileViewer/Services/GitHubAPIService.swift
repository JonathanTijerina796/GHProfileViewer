
//
//  GitHubAPIService.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import Foundation

// MARK: - Servicio para consumir la API de GitHub
class GitHubAPIService {
    // Inicializador público - cada ViewModel puede crear su instancia
    init() {}
    
    private let baseURL = "https://api.github.com" //endpoint
    
        // MARK: - Obtener datos de un usuario
    func fetchUser(username: String) async throws -> User {
        guard let url = URL(string: "\(baseURL)/users/\(username)") else {
            throw URLError(.badURL)
        }
        
        print("ENDPOINT: \(url.absoluteString)")
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        // Mostrar JSON respuesta
        if let jsonString = String(data: data, encoding: .utf8) {
            print("RESPUESTA JSON:")
            print(jsonString)
        }
        
        let user = try JSONDecoder().decode(User.self, from: data)
        return user
    }
    
        // MARK: - Obtener repositorios de un usuario
    func fetchRepos(username: String) async throws -> [Repository] {
        guard let url = URL(string: "\(baseURL)/users/\(username)/repos") else {
            throw URLError(.badURL)
        }
        
        print("ENDPOINT: \(url.absoluteString)")
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        // Mostrar JSON respuesta (truncado para no saturar consola)
        if let jsonString = String(data: data, encoding: .utf8) {
            print("RESPUESTA JSON:")
            let truncatedJSON = String(jsonString.prefix(1000))
            print(truncatedJSON)
            if jsonString.count > 1000 {
                print("... (JSON truncado - total: \(jsonString.count) caracteres)")
            }
        }
        
        let repositories = try JSONDecoder().decode([Repository].self, from: data)
        return repositories
    }
    
    // MARK: - Obtener seguidores de un usuario
    func fetchFollowers(username: String) async throws -> [Follower] {
        print("🔵 [API] Iniciando request para seguidores de: \(username)")
        
        guard let url = URL(string: "\(baseURL)/users/\(username)/followers") else {
            print("❌ [API] Error: URL inválida para seguidores de \(username)")
            throw URLError(.badURL)
        }
        
        print("🌐 [API] URL construida: \(url.absoluteString)")
        
        do {
            print("📡 [API] Enviando request para seguidores...")
            let startTime = Date()
            let (data, response) = try await URLSession.shared.data(from: url)
            let duration = Date().timeIntervalSince(startTime)
            
            if let httpResponse = response as? HTTPURLResponse {
                print("📊 [API] Status Code: \(httpResponse.statusCode)")
                print("⏱️ [API] Duración: \(String(format: "%.2f", duration))s")
                print("📦 [API] Tamaño de datos: \(data.count) bytes")
            }
            
            // Mostrar JSON crudo (solo los primeros 1000 caracteres para no saturar)
            if let jsonString = String(data: data, encoding: .utf8) {
                print("📄 [API] JSON crudo de seguidores:")
                print("------- INICIO JSON FOLLOWERS -------")
                let truncatedJSON = String(jsonString.prefix(1000))
                print(truncatedJSON)
                if jsonString.count > 1000 {
                    print("... (JSON truncado - total: \(jsonString.count) caracteres)")
                }
                print("------- FIN JSON FOLLOWERS -------")
            }
            
            print("🔄 [API] Parseando JSON a array de Follower...")
            let followers = try JSONDecoder().decode([Follower].self, from: data)
            print("✅ [API] \(followers.count) seguidores parseados exitosamente")
            
            return followers
            
        } catch {
            print("❌ [API] Error en fetchFollowers: \(error.localizedDescription)")
            throw error
        }
    }
}


