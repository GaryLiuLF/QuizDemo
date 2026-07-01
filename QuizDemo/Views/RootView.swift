//
//  RootView.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import SwiftUI

struct RootView: View {
    @AppStorage("hasSeenWelcome") private var hasSeenWelcome = false
    @StateObject private var searchViewModel = SearchViewModel()

    var body: some View {
        Group {
            if hasSeenWelcome {
                NavigationStack {
                    SearchView(viewModel: searchViewModel)
                        .navigationDestination(for: String.self) { pokemonName in
                            PokemonDetailView(pokemonName: pokemonName)
                        }
                }
            } else {
                SplashView {
                    hasSeenWelcome = true
                }
            }
        }
    }
}
