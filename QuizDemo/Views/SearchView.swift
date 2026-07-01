//
//  SearchView.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import SwiftUI

struct SearchView: View {
    @ObservedObject var viewModel: SearchViewModel

    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                TextField("Search species by name", text: $viewModel.searchText)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                Button("Search") {
                    Task { await viewModel.search() }
                }
                .buttonStyle(.borderedProminent)
                .disabled(!viewModel.canSearch || viewModel.isLoading)
            }
            .padding(.horizontal)
            .padding(.top, 8)

            contentView
        }
        .navigationTitle("Pokémon Search")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private var contentView: some View {
        if viewModel.isLoading && viewModel.species.isEmpty {
            Spacer()
            ProgressView("Searching...")
            Spacer()
        } else if let errorMessage = viewModel.errorMessage {
            Spacer()
            Text(errorMessage)
                .foregroundStyle(.red)
                .multilineTextAlignment(.center)
                .padding()
            Spacer()
        } else if viewModel.hasSearched && viewModel.species.isEmpty {
            Spacer()
            Text("No species found.")
                .foregroundStyle(.secondary)
            Spacer()
        } else {
            List {
                ForEach(viewModel.species) { species in
                    SpeciesSectionView(species: species)
                        .onAppear {
                            Task {
                                await viewModel.loadNextPageIfNeeded(currentSpecies: species.name)
                            }
                        }
                }

                if viewModel.isLoading && !viewModel.species.isEmpty {
                    HStack {
                        Spacer()
                        ProgressView()
                        Spacer()
                    }
                    .listRowSeparator(.hidden)
                }
            }
            .listStyle(.plain)
        }
    }
}

private struct SpeciesSectionView: View {
    let species: PokemonSpecies

    var body: some View {
        Section {
            ForEach(species.pokemon_v2_pokemons) { pokemon in
                NavigationLink(value: pokemon.name) {
                    PokemonRowView(
                        name: pokemon.name,
                        colorName: species.pokemon_v2_pokemoncolor?.name
                    )
                }
                .listRowInsets(EdgeInsets())
            }
        } header: {
            VStack(alignment: .leading, spacing: 4) {
                Text(species.name.capitalized)
                    .font(.headline)
                Text("Capture rate: \(species.capture_rate ?? 0)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .textCase(nil)
            .padding(.vertical, 4)
        }
    }
}

private struct PokemonRowView: View {
    let name: String
    let colorName: String?

    var body: some View {
        Text(name.capitalized)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(PokemonColorMapper.color(for: colorName))
            .foregroundStyle(textColor)
    }

    private var textColor: Color {
        switch colorName?.lowercased() {
        case "black", "blue", "brown", "purple", "red", "gray", "grey":
            return .white
        default:
            return .primary
        }
    }
}

#Preview {
    NavigationStack {
        SearchView(viewModel: SearchViewModel())
    }
}
