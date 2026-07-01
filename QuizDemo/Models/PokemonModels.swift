//
//  PokemonModels.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import Foundation

// MARK: - Search Response
struct SearchSpeciesResponse: Decodable {
    let pokemon_v2_pokemonspecies: [PokemonSpecies]
    let pokemon_v2_pokemonspecies_aggregate: AggregateCount
}

struct AggregateCount: Decodable {
    let aggregate: CountWrapper?
}

struct CountWrapper: Decodable {
    let count: Int
}

// MARK: - Species
struct PokemonSpecies: Decodable, Identifiable, Hashable {
    let id: Int
    let name: String
    let capture_rate: Int?
    let pokemon_v2_pokemoncolor: PokemonColor?
    let pokemon_v2_pokemons: [PokemonSummary]
}

struct PokemonColor: Decodable, Hashable {
    let id: Int?
    let name: String
}

struct PokemonSummary: Decodable, Identifiable, Hashable {
    let id: Int
    let name: String
}

// MARK: - Detail Response
struct PokemonDetailResponse: Decodable {
    let pokemon_v2_pokemon: [PokemonDetail]
}

struct PokemonDetail: Decodable, Identifiable {
    let id: Int
    let name: String
    let pokemon_v2_pokemonabilities: [PokemonAbilityEntry]

    var abilities: [String] {
        pokemon_v2_pokemonabilities.compactMap { $0.pokemon_v2_ability?.name }
    }
}

struct PokemonAbilityEntry: Decodable {
    let id: Int?
    let pokemon_v2_ability: PokemonAbility?
}

struct PokemonAbility: Decodable {
    let name: String
}
