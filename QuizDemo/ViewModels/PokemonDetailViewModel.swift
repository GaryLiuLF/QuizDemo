//
//  PokemonDetailViewModel.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import Foundation

final class PokemonDetailViewModel: ObservableObject {
    @Published var pokemon: PokemonDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?

    func load(name: String) async {
        isLoading = true
        errorMessage = nil
        pokemon = nil
        defer { isLoading = false }

        do {
            let response: PokemonDetailResponse = try await GraphQLService.shared.perform(
                query: Self.detailQuery,
                variables: ["name": name]
            )
            pokemon = response.pokemon_v2_pokemon.first
            if pokemon == nil {
                errorMessage = "Pokémon not found."
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private static let detailQuery = """
    query PokemonDetail($name: String!) {
      pokemon_v2_pokemon(where: { name: { _eq: $name } }, limit: 1) {
        id
        name
        pokemon_v2_pokemonabilities {
          id
          pokemon_v2_ability {
            name
          }
        }
      }
    }
    """
}
