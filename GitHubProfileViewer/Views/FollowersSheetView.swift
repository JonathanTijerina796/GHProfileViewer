//
//  FollowersSheetView.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import SwiftUI

// MARK: - Sheet para mostrar lista de seguidores
struct FollowersSheetView: View {
    
    @ObservedObject var viewModel: UserViewModel  // ViewModel compartido
    @Environment(\.dismiss) private var dismiss   // Para cerrar el sheet
    
    var body: some View {
        NavigationStack {
            
            // MARK: - Lista de seguidores
            List(viewModel.followers) { follower in
                FollowerRowView(follower: follower)
            }
            .listStyle(PlainListStyle())  // Lista sin separadores adicionales
            
            // MARK: - Estado vacío
            .overlay {
                if viewModel.followers.isEmpty && !viewModel.isLoading {
                    VStack(spacing: 16) {
                        Image(systemName: "person.2.slash")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("No hay seguidores")
                            .font(.headline)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            // MARK: - Navegación
            .navigationTitle("Seguidores")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Vista de fila de seguidor
struct FollowerRowView: View {
    let follower: Follower
    
    var body: some View {
        HStack(spacing: 12) {
            
            // MARK: - Foto del seguidor
            AsyncImage(url: URL(string: follower.avatarURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                // Placeholder redondo mientras carga
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .overlay(
                        Image(systemName: "person.circle")
                            .foregroundColor(.gray)
                    )
            }
            .frame(width: 50, height: 50)
            .clipShape(Circle())
            
            // MARK: - Nombre del seguidor
            VStack(alignment: .leading, spacing: 4) {
                Text(follower.login)
                    .font(.headline)
                    .fontWeight(.medium)
                
                Text("@\(follower.login)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // MARK: - Icono indicador
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())  // Hacer toda la fila tappeable
    }
}

/*
¿Qué hace esta vista?

👥 LISTA DE SEGUIDORES:
- Muestra todos los seguidores del usuario
- Cada fila: foto + username
- Placeholder mientras cargan las fotos

📱 UX COMPLETA:
- NavigationStack con título "Seguidores"
- Botón "Cerrar" en barra superior
- Estado vacío si no hay seguidores
- Lista scrolleable

🎨 DISEÑO CONSISTENTE:
- Misma estructura que otras listas
- AsyncImage con placeholders
- Espaciado y tipografía uniforme
- Indicador visual de interacción

💡 DETALLES:
- PlainListStyle para look limpio
- contentShape para área de tap completa
- Environment dismiss para cerrar sheet
*/

// MARK: - Preview
#Preview {
    FollowersSheetView(viewModel: UserViewModel())
}
