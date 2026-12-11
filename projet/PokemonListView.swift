//
//  PokemonListView.swift
//  projet
//
//  Created by Apprenant 29 on 25/11/2026.
//


import SwiftUI
import SwiftData

struct PokemonListView: View {

    @Environment(PokemonViewModel.self) var viewModel
    
    @Query(sort: \Pokemon.nom, order: .forward) private var pokemons: [Pokemon]

    var body: some View {

        ScrollView {

            VStack(spacing: 10) {

                //j'utilise plus ma liste dans mon observable let pokemonsFiltres = viewModel.filtrerPokemons()
                
                let pokemonsFiltres = viewModel.filtrerPokemons(pokemons: pokemons)
                //on ajoute les pokemons recup par swiftData

                
                if pokemons.isEmpty {
                    Text("Il n'y a pas de Pokémon")
                } else if pokemonsFiltres.isEmpty {

                    VStack(spacing: 10) {

                        Text("Il n'existe aucun Pokémon de type")
                            .foregroundStyle(.white)
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        ForEach(viewModel.filtresTypes, id: \.self) { type in
                            
                            Text(type.typeNom)
                                .font(.caption)
                                .bold()
                                .foregroundStyle(.white)
                                .padding(.horizontal, 15)
                                .padding(.vertical, 8)
                                .background(type.typeCouleur)
                                .clipShape(Capsule())
                        }

                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                } else {

                    ForEach(pokemonsFiltres) { pokemon in

                        NavigationLink {

                            PokemonDetailView(pokemon: pokemon)

                        } label: {

                            HStack {

                                VStack(alignment: .leading) {

                                    Text(pokemon.nom)
                                        .font(.headline)
                                        .bold()
                                        .foregroundStyle(.white)
                                        .padding(.bottom)

                                    HStack {

                                        ForEach(pokemon.types, id: \.self) { type in

                                            Text(type.typeNom)
                                                .font(.caption)
                                                .bold()
                                                .foregroundStyle(.white)
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 5)
                                                .background(type.typeCouleur)
                                                .clipShape(Capsule())

                                        }
                                    }
                                }

                                Spacer()

                                AsyncImage(url: URL(string: pokemon.imageURL)) { image in

                                    image
                                        .resizable()
                                        .scaledToFit()

                                } placeholder: {

                                    ProgressView()

                                }
                                .frame(width: 90, height: 90)

                            }
                            .padding()
                            .background(pokemon.types[0].typeCouleur.opacity(0.5))
                            .clipShape(RoundedRectangle(cornerRadius: 12))

                        }
                        .buttonStyle(.plain)

                    }
                }
            }
            .padding()
        }
    }
}
