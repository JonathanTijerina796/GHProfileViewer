//
//  ImageSheetView.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import SwiftUI

// MARK: - Sheet para mostrar imagen ampliada
struct ImageSheetView: View {
    
    let imageURL: String  // URL de la imagen a mostrar
    @Environment(\.dismiss) private var dismiss  // Para cerrar el sheet
    
    var body: some View {
        NavigationStack {
            
            // MARK: - Imagen centrada
            AsyncImage(url: URL(string: imageURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)  // Mantener proporción
            } placeholder: {
                // Placeholder mientras carga
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black.opacity(0.9))  // Fondo oscuro
            
            // MARK: - Barra de navegación con botón cerrar
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") {
                        dismiss()  // Cerrar sheet
                    }
                    .foregroundColor(.white)
                }
            }
        }
        .preferredColorScheme(.dark)  // Forzar modo oscuro para mejor visualización
    }
}



// MARK: - Preview
#Preview {
    ImageSheetView(imageURL: "https://avatars.githubusercontent.com/u/583231?v=4")
}
