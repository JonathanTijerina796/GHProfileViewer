//
//  RepositoriesListView.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import SwiftUI

// MARK: - Vista de lista completa de repositorios
struct RepositoriesListView: View {
    
    @ObservedObject var viewModel: UserViewModel  // ViewModel compartido
    
    var body: some View {
        
        // MARK: - Lista de todos los repositorios
        List(viewModel.repositories) { repository in
            RepositoryDetailRowView(repository: repository)
        }
        .listStyle(PlainListStyle())
        
        // MARK: - Estado vacío
        .overlay {
            if viewModel.repositories.isEmpty && !viewModel.isLoading {
                VStack(spacing: 16) {
                    Image(systemName: "folder.badge.questionmark")
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                    Text("No hay repositorios")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
            }
        }
        
        // MARK: - Navegación
        .navigationTitle("Repositorios")
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Vista detallada de repositorio (más info que en perfil)
struct RepositoryDetailRowView: View {
    let repository: Repository
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // MARK: - Header con nombre y fork indicator
            HStack {
                Text(repository.name)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                // Indicador si es fork
                if repository.fork {
                    Label("Fork", systemImage: "arrow.branch")
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.orange.opacity(0.2))
                        .foregroundColor(.orange)
                        .cornerRadius(8)
                }
            }
            
            // MARK: - Descripción del repositorio
            if let description = repository.description {
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(3)  // Máximo 3 líneas
            } else {
                Text("Sin descripción")
                    .font(.subheadline)
                    .foregroundColor(.gray)  // ✅ Cambié .tertiary por .gray
                    .italic()
            }
            
            // MARK: - Footer con lenguaje
            HStack {
                
                // Lenguaje del repositorio
                if let language = repository.language {
                    HStack(spacing: 4) {
                        Circle()
                            .fill(languageColor(for: language))  // ✅ Corregí "langu" por "languageColor(for: language)"
                            .frame(width: 12, height: 12)
                        Text(language)
                            .font(.caption)
                            .fontWeight(.medium)
                    }
                } else {
                    Text("Sin lenguaje")
                        .font(.caption)
                        .foregroundColor(.gray)  // ✅ Cambié .tertiary por .gray
                }
                
                Spacer()
                
                // Fork status text
                Text(repository.fork ? "Sí" : "No")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.leading)
            }
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())  // Hacer toda la fila tappeable
    }
    
    // MARK: - Helper para colores de lenguajes
    private func languageColor(for language: String) -> Color {
        switch language.lowercased() {
        case "swift": return .orange
        case "javascript": return .yellow
        case "typescript": return .blue
        case "python": return .green
        case "java": return .red
        case "kotlin": return .purple
        case "dart": return .cyan
        default: return .gray
        }
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        RepositoriesListView(viewModel: UserViewModel())
    }
}
