//
//
// LoginView.swift
// Swiftie
//
// Created by sturdytea on 02.11.2025.
//
// GitHub: https://github.com/sturdytea
//
    

import SwiftUI
import AuthenticationServices

struct LoginView: View {
    @State private var isSignedIn = false
    
    var body: some View {
        VStack {
            Image("Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 80)
                .padding(.vertical)
            Text("Welcome to Swiftie!")
                .font(.title2)
            SignInWithAppleButton(
                .signIn,
                onRequest: { request in
                    request.requestedScopes = [.fullName, .email]
                },
                onCompletion: handleAuthorization
            )
            .signInWithAppleButtonStyle(.black)
            .frame(width: 250, height: 45)
        }
        .fullScreenCover(isPresented: $isSignedIn) {
            HomeView()
        }
    }
    
    
    private func handleAuthorization(_ result: Result<ASAuthorization, Error>) {
        switch result {
        case .success(let auth):
            if let credetials = auth.credential as? ASAuthorizationAppleIDCredential {
                print("Signed in : \(credetials.user)")
                UserDefaults.standard.set(true, forKey: "isSignedIn")
                isSignedIn = true
            }
        case .failure(let error):
            print("Authorization failed: \(error.localizedDescription)")
        }
    }
}

#Preview {
    LoginView()
}
