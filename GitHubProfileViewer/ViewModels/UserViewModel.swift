//
//  UserViewModel.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import Foundation

// MARK: - ViewModel central de la aplicación
@MainActor  // Todas las actualizaciones de UI deben ser en el hilo principal
class UserViewModel: ObservableObject {
    
    // MARK: - Estados observables (@Published = las vistas se actualizan automáticamente)
    @Published var isLoading = false           // ¿Está cargando datos?
    @Published var errorMessage: String?       // Mensaje de error (si hay)
    @Published var user: User?                 // Datos del usuario actual
    @Published var repositories: [Repository] = []  // Lista de repositorios
    @Published var followers: [Follower] = []  // Lista de seguidores
    
    // MARK: - Servicio de API
    private let apiService = GitHubAPIService()
    
    // MARK: - Cargar datos de usuario
    func loadUser(username: String) async {
        //  Limpiar estado anterior
        errorMessage = nil
        isLoading = true
        
        do {
            //Hacer request a la API
            let fetchedUser = try await apiService.fetchUser(username: username)
            
            //  Actualizar estado con éxito
            self.user = fetchedUser
            
            //  Cargar automáticamente repositorios y seguidores
            await loadRepositories(username: username)
            await loadFollowers(username: username)
            
        } catch {
            //  Manejar errores
            self.errorMessage = "Error al cargar usuario: \(error.localizedDescription)"
            self.user = nil
        }
        
        //  Terminar estado de carga
        isLoading = false
    }
    
    // MARK: - Cargar repositorios
    func loadRepositories(username: String) async {
        do {
            let fetchedRepos = try await apiService.fetchRepos(username: username)
            self.repositories = fetchedRepos
        } catch {
            self.errorMessage = "Error al cargar repositorios: \(error.localizedDescription)"
        }
    }
    
    // MARK: - Cargar seguidores
    func loadFollowers(username: String) async {
        do {
            let fetchedFollowers = try await apiService.fetchFollowers(username: username)
            self.followers = fetchedFollowers
        } catch {
            self.errorMessage = "Error al cargar seguidores: \(error.localizedDescription)"
        }
    }
    
    // MARK: - Método para limpiar todos los datos
    func clearData() {
        user = nil
        repositories = []
        followers = []
        errorMessage = nil
    }
}

