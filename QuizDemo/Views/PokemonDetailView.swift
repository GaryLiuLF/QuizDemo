//
//  PokemonDetailView.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import SwiftUI

struct PokemonDetailView: View {
    let pokemonName: String

    @StateObject private var viewModel = PokemonDetailViewModel()

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading...")
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
                    .padding()
            } else if let pokemon = viewModel.pokemon {
                List {
                    Section("Name") {
                        Text(pokemon.name.capitalized)
                    }

                    Section("Abilities") {
                        if pokemon.abilities.isEmpty {
                            Text("No abilities found.")
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(pokemon.abilities, id: \.self) { ability in
                                Text(ability.capitalized)
                            }
                        }
                    }
                }
            } else {
                Text("Pokémon not found.")
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle(pokemonName.capitalized)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.load(name: pokemonName)
        }
    }
}

#Preview {
    NavigationStack {
        PokemonDetailView(pokemonName: "pikachu")
    }
}
