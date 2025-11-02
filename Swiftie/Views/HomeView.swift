//
//
// HomeView.swift
// Swiftie
//
// Created by sturdytea on 02.11.2025.
//
// GitHub: https://github.com/sturdytea
//
    

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("SwiftLearn Home")
                    .font(.title)
                    .padding()
                Text("Topics will appear here.")
                    .foregroundColor(.secondary)
            }
            .navigationTitle("Home")
        }
    }
}

//#Preview {
//    HomeView()
//}
