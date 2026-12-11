//
//  pokemon.swift
//  projet
//
//  Created by Apprenant 29 on 24/11/2026.
//

import SwiftUI
import SwiftData

struct PokemonView: View {
    
    @Environment(\.modelContext) private var context
    //recupération du modelContext que je stocke dans context
    
    @State private var viewModel = PokemonViewModel()
    
    @State private var afficherFormulaire = false
    //afficher le formulaire
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Color(red: 0.04, green: 0.09, blue: 0.13)
                    .ignoresSafeArea()
                
                VStack {
                    
                    HStack{
                        
                        Spacer()
                        
                        Text("Pokédex")
                            .font(.largeTitle)
                            .bold()
                            .foregroundStyle(.white)
                        
                        Spacer()
                        
                        Button {
                            afficherFormulaire = true
                        } label: {
                            Image(systemName: "plus.app")
                                .font(.largeTitle)
                                .bold()
                                .foregroundStyle(.white)
                                .frame(width: 44, height: 44)
                                .background(Color(red: 0.04, green: 0.09, blue: 0.13))
                                .clipShape(RoundedRectangle(cornerRadius: 12))

                        }
                        .sheet(isPresented: $afficherFormulaire) {
                            PokemonFormView()
                        }
                        //.sheet affiche une fenetre qui apparait au dessus de mon écran, isPresented indique si la fenetre est visible ou non
                        
                    }
                    .padding(.horizontal, 25)
                    .padding(.vertical)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        
                        HStack {
                            
                            ForEach(TypePokemon.allCases, id: \.self) { type in
                                
                                Button(type.typeNom) {
                                    
                                    viewModel.ajouterOuRetirerFiltre(type: type)
                                
                                }
                                .font(.headline)
                                .foregroundStyle(.white)
                                .padding(8)
                                .background(viewModel.filtresTypes.contains(type) ? type.typeCouleur : type.typeCouleur.opacity(0.4))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    PokemonListView()
                    
                }
            }
            .task {
                if let pokemonExistants = try? context.fetch(FetchDescriptor<Pokemon>()),
                   pokemonExistants.isEmpty {

                    for pokemon in pokemons {
                        context.insert(pokemon)
                    }
                }
            } //on demande a swift d'executer ce bloc a chaque fois que la view apparait, on prépare une recherche dans SwiftData, on récupère tous les pokemons, donc là on donne deux conditions que la récupérations des pokemons ait réussis et que le tableau soit vide, on parcourt dès lors mon tableau deja existant et on ajoute chaque pokemon dans mon SwiftData pokemons grace a context.insert
        }
        .environment(viewModel)
    }
}

#Preview {
    TabView {

        PokemonView()
            .tabItem {
                Image(systemName: "list.bullet")
                Text("Pokédex")
            }

        PokemonMapView()
            .tabItem {
                Image(systemName: "map")
                Text("Carte")
            }
    }
    .tint(.white)
    .modelContainer(for: Pokemon.self)
    
}
