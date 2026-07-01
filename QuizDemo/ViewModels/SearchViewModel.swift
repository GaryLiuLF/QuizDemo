//
//  SearchViewModel.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import Foundation

final class SearchViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var species: [PokemonSpecies] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var currentPage = 0
    @Published var totalCount = 0
    @Published var hasSearched = false

    let pageSize = 10

    var hasMorePages: Bool {
        (currentPage + 1) * pageSize < totalCount
    }

    var canSearch: Bool {
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func search(reset: Bool = true) async {
        let keyword = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !keyword.isEmpty else { return }

        if reset {
            currentPage = 0
            species = []
        }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let response: SearchSpeciesResponse = try await GraphQLService.shared.perform(
                query: Self.searchQuery,
                variables: [
                    "name": "%\(keyword)%",
                    "limit": pageSize,
                    "offset": currentPage * pageSize
                ]
            )

            if reset {
                species = response.pokemon_v2_pokemonspecies
            } else {
                species.append(contentsOf: response.pokemon_v2_pokemonspecies)
            }

            totalCount = response.pokemon_v2_pokemonspecies_aggregate.aggregate?.count ?? 0
            hasSearched = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func loadNextPageIfNeeded(currentSpecies speciesName: String) async {
        guard species.last?.name == speciesName else { return }
        await loadNextPage()
    }

    func loadNextPage() async {
        guard !isLoading, hasMorePages else { return }
        currentPage += 1
        await search(reset: false)
    }

    private static let searchQuery = """
    query SearchSpecies($name: String!, $limit: Int!, $offset: Int!) {
      pokemon_v2_pokemonspecies(
        where: { name: { _ilike: $name } }
        limit: $limit
        offset: $offset
        order_by: { id: asc }
      ) {
        id
        name
        capture_rate
        pokemon_v2_pokemoncolor {
          id
          name
        }
        pokemon_v2_pokemons {
          id
          name
        }
      }
      pokemon_v2_pokemonspecies_aggregate(where: { name: { _ilike: $name } }) {
        aggregate { count }
      }
    }
    """
}
