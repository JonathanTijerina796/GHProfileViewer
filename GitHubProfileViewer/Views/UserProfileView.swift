//
//  UserProfileView.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import SwiftUI

// MARK: - Vista del perfil de usuario
struct UserProfileView: View {
    
    // MARK: - Propiedades
    @ObservedObject var viewModel: UserViewModel  // ViewModel compartido desde SearchView
    @State private var showFollowers = false     // Controla sheet de seguidores
    @State private var showImageSheet = false    // Controla sheet de imagen ampliada
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // MARK: - Información del usuario
                if let user = viewModel.user {
                    
                    // MARK: - Foto de perfil (tappeable)
                    AsyncImage(url: URL(string: user.avatarURL)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        // Placeholder mientras carga la imagen
                        RoundedRectangle(cornerRadius: 50)
                            .fill(Color.gray.opacity(0.3))
                            .overlay(
                                Image(systemName: "person.circle")
                                    .font(.system(size: 40))
                                    .foregroundColor(.gray)
                            )
                    }
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
                    .onTapGesture {
                        showImageSheet = true  // Abrir sheet con imagen ampliada
                    }
                    
                    // MARK: - Nombre del usuario
                    Text(user.name ?? user.login)  // Mostrar nombre real o username
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("@\(user.login)")  // Username
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    // MARK: - Bio (si existe)
                    if let bio = user.bio {
                        Text(bio)
                            .font(.body)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    
                    // MARK: - Estadísticas del usuario
                    HStack(spacing: 30) {
                        
                        // Número de repositorios
                        VStack {
                            Text("\(user.publicRepos)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("Repos")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        // Número de seguidores (tappeable)
                        VStack {
                            Text("\(user.followers)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("Seguidores")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .onTapGesture {
                            showFollowers = true  // Abrir sheet de seguidores
                        }
                        .foregroundColor(.blue)  // Indicar que es tappeable
                        
                        // Número de seguidos
                        VStack {
                            Text("\(user.following)")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("Siguiendo")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical)
                    
                    Divider()
                    
                    // MARK: - Sección de repositorios
                    VStack(alignment: .leading, spacing: 12) {
                        
                        HStack {
                            Text("Repositorios")
                                .font(.headline)
                                .fontWeight(.bold)
                            Spacer()
                        }
                        .padding(.horizontal)
                        
                        // MARK: - Mostrar primeros 2 repositorios
                        ForEach(Array(viewModel.repositories.prefix(2))) { repo in
                            RepositoryRowView(repository: repo)
                        }
                        
                        // MARK: - Botón "Ver más repositorios"
                        if viewModel.repositories.count > 2 {
                            NavigationLink(destination: RepositoriesListView(viewModel: viewModel)) {
                                HStack {
                                    Text("Ver más repositorios")
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.caption)
                                }
                                .foregroundColor(.blue)
                                .padding()
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(8)
                            }
                            .padding(.horizontal)
                        }
                    }
                }
                
            }
            .padding()
        }
        .navigationTitle("Perfil")
        .navigationBarTitleDisplayMode(.inline)
        // MARK: - Sheets
        .sheet(isPresented: $showFollowers) {
            FollowersSheetView(viewModel: viewModel)
        }
        .sheet(isPresented: $showImageSheet) {
            if let user = viewModel.user {
                ImageSheetView(imageURL: user.avatarURL)
            }
        }
    }
}

// MARK: - Vista de fila de repositorio
struct RepositoryRowView: View {
    let repository: Repository
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            // Nombre del repositorio
            Text(repository.name)
                .font(.headline)
                .fontWeight(.semibold)
            
            // Descripción (si existe)
            if let description = repository.description {
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            
            // Lenguaje del repositorio
            if let language = repository.language {
                Text(language)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.blue.opacity(0.2))
                    .foregroundColor(.blue)
                    .cornerRadius(12)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(8)
        .padding(.horizontal)
    }
}

/*
¿Qué hace esta vista?

👤 PERFIL COMPLETO:
- Foto (tappeable para ampliar)
- Nombre y username
- Bio si existe
- Estadísticas (repos, seguidores, siguiendo)

📊 INTERACTIVIDAD:
- Foto → abre ImageSheetView
- Seguidores → abre FollowersSheetView
- "Ver más repos" → navega a RepositoriesListView

🎨 DISEÑO:
- AsyncImage con placeholder
- Cards para repositorios
- Estadísticas en fila horizontal
- Separadores y espaciado consistente

📱 SHEETS & NAVEGACIÓN:
- 2 sheets diferentes
- NavigationLink para repos
- Barra de navegación con título
*/

// MARK: - Preview
#Preview {
    NavigationStack {
        UserProfileView(viewModel: UserViewModel())
    }
}
