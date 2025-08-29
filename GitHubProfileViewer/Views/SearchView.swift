//
//  SearchView.swift
//  GitHubProfileViewer
//
//  Created by Jonathan Tijerina on 28/08/25.
//

import SwiftUI

// MARK: - Vista principal de búsqueda
struct SearchView: View {
    
    // MARK: - Estados locales
    @StateObject private var viewModel = UserViewModel()  // ViewModel compartido
    @State private var username = ""                      // Texto del campo de búsqueda
    @State private var showAlert = false                  // Mostrar alerta de error
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                // MARK: - Header con título
                Text("GitHub Profile Viewer")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top)
                
                Spacer()
                
                // MARK: - Campo de búsqueda
                VStack(spacing: 16) {
                    TextField("Ingresa un username", text: $username)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .autocapitalization(.none)      // No capitalizar automáticamente
                        .disableAutocorrection(true)   // No autocorrección
                        .padding(.horizontal)
                    
                    // MARK: - Botón de búsqueda
                    Button(action: {
                        searchUser()
                    }) {
                        HStack {
                            if viewModel.isLoading {
                                ProgressView()              // Spinner mientras carga
                                    .scaleEffect(0.8)
                                Text("Buscando...")
                            } else {
                                Image(systemName: "magnifyingglass")
                                Text("Buscar")
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(username.isEmpty ? Color.gray : Color.blue)  // Gris si está vacío
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(username.isEmpty || viewModel.isLoading)  // Deshabilitado si está vacío o cargando
                    .padding(.horizontal)
                }
                
                Spacer()
                
                // MARK: - Mostrar perfil si hay usuario cargado
                if let user = viewModel.user {
                    NavigationLink(destination: UserProfileView(viewModel: viewModel)) {
                        Text("Ver perfil de \(user.login)")
                            .font(.headline)
                            .foregroundColor(.blue)
                            .padding()
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .navigationBarHidden(true)        // Ocultar barra de navegación por defecto
            .alert("Error", isPresented: $showAlert) {  // Alerta de error
                Button("OK") { }
            } message: {
                Text(viewModel.errorMessage ?? "Error desconocido")
            }
            .onChange(of: viewModel.errorMessage) { _, errorMessage in
                showAlert = errorMessage != nil  // Mostrar alerta si hay error
            }
        }
    }
    
    // MARK: - Función de búsqueda
    private func searchUser() {
        // 1. Validar que el campo no esté vacío
        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }
        
        // 2. Llamar al ViewModel para cargar usuario
        Task {
            await viewModel.loadUser(username: username)
        }
    }
}
/*
 
 ¿Qué hace esta vista?
 
 🔍 PANTALLA DE BÚSQUEDA:
 - Campo de texto para username
 - Botón que cambia según el estado (normal/cargando)
 - Validación: no permite buscar si está vacío
 
 📱 ESTADOS REACTIVOS:
 - isLoading → muestra spinner en botón
 - errorMessage → muestra alerta automáticamente
 - user → aparece link para ir al perfil
 
 🎨 UX INTELIGENTE:
 - Botón gris si campo vacío
 - Deshabilitado mientras carga
 - Navegación automática cuando hay usuario
 
 🚀 NAVEGACIÓN:
 - NavigationStack para iOS 16+
 - NavigationLink al perfil cuando hay datos
 */

// MARK: - Preview para Xcode
#Preview {
    SearchView()
}
