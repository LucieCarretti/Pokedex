////
////  pokemon.swift
////  projet
////
////  Created by Apprenant 29 on 24/11/2026.
////
//
//import SwiftUI
//
//struct Pokemon: Identifiable {
//    
//    var id = UUID()
//    
//    var nom: String
//    var types: [TypePokemon]
//    var taille: Int
//    var poids: Double
//    var description: String
//    var imageURL: String
//}
//
//enum TypePokemon: String, CaseIterable {
//    
//    case plante, poison, feu, eau, insecte
//    case normal, vol, electrique, sol, roche
//    case combat, psy, tenebres, spectre, acier
//    case glace, dragon, fee
//    
//    var typeNom: String {
//        
//        switch self {
//            
//        case .plante:
//            return "Plante"
//        case .poison:
//            return "Poison"
//        case .feu:
//            return "Feu"
//        case .eau:
//            return "Eau"
//        case .insecte:
//            return "Insecte"
//        case .normal:
//            return "Normal"
//        case .vol:
//            return "Vol"
//        case .electrique:
//            return "Électrik"
//        case .sol:
//            return "Sol"
//        case .roche:
//            return "Roche"
//        case .combat:
//            return "Combat"
//        case .psy:
//            return "Psy"
//        case .tenebres:
//            return "Ténèbres"
//        case .spectre:
//            return "Spectre"
//        case .acier:
//            return "Acier"
//        case .glace:
//            return "Glace"
//        case .dragon:
//            return "Dragon"
//        case .fee:
//            return "Fée"
//        }
//    }
//    
//    var typeCouleur: Color {
//        
//        switch self {
//           
//        case .plante:
//            return .green
//        case .poison:
//            return .purple
//        case .feu:
//            return .red
//        case .eau:
//            return .blue
//        case .insecte:
//            return Color.green.opacity(0.7)
//        case .normal:
//            return .gray
//        case .vol:
//            return .cyan
//        case .electrique:
//            return .yellow
//        case .sol:
//            return Color.brown.opacity(0.7)
//        case .roche:
//            return .brown
//        case .combat:
//            return .orange
//        case .psy:
//            return .pink
//        case .tenebres:
//            return .black
//        case .spectre:
//            return .indigo
//        case .acier:
//            return Color.gray.opacity(0.7)
//        case .glace:
//            return .cyan
//        case .dragon:
//            return .indigo
//        case .fee:
//            return Color.pink.opacity(0.7)
//        }
//    }
//}
//
//let pokemons: [Pokemon] = [
//    Pokemon(
//        nom: "Bulbizarre",
//        types: [.plante, .poison],
//        taille: 70,
//        poids: 6.9,
//        description: "Un étrange bulbe pousse sur son dos depuis sa naissance.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png"
//    ),
//    Pokemon(
//        nom: "Salamèche",
//        types: [.feu],
//        taille: 60,
//        poids: 8.5,
//        description: "La flamme au bout de sa queue indique son état de santé.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/4.png"
//    ),
//    Pokemon(
//        nom: "Carapuce",
//        types: [.eau],
//        taille: 50,
//        poids: 9,
//        description: "Il se protège grâce à sa carapace.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/7.png"
//    ),
//    Pokemon(
//        nom: "Chenipan",
//        types: [.insecte],
//        taille: 30,
//        poids: 2.9,
//        description: "Il possède de petites pattes qui lui permettent de grimper.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/10.png"
//    ),
//    Pokemon(
//        nom: "Coconfort",
//        types: [.insecte, .poison],
//        taille: 60,
//        poids: 10,
//        description: "Il attend patiemment son évolution dans son cocon.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/14.png"
//    ),
//    Pokemon(
//        nom: "Rondoudou",
//        types: [.normal, .fee],
//        taille: 50,
//        poids: 5.5,
//        description: "Sa chanson peut endormir ceux qui l'écoutent.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/39.png"
//    ),
//    Pokemon(
//        nom: "Roucool",
//        types: [.normal, .vol],
//        taille: 30,
//        poids: 1.8,
//        description: "Il vole souvent près des villes et des forêts.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/16.png"
//    ),
//    Pokemon(
//        nom: "Rattata",
//        types: [.normal],
//        taille: 30,
//        poids: 3.5,
//        description: "Il possède des dents très solides qui poussent constamment.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/19.png"
//    ),
//    Pokemon(
//        nom: "Pikachu",
//        types: [.electrique],
//        taille: 40,
//        poids: 6,
//        description: "Il stocke de l'électricité dans ses joues.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/25.png"
//    ),
//    Pokemon(
//        nom: "Mélofée",
//        types: [.fee],
//        taille: 60,
//        poids: 7.5,
//        description: "On raconte qu'il apparaît les nuits de pleine lune.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/35.png"
//    ),
//    Pokemon(
//        nom: "Goupix",
//        types: [.feu],
//        taille: 60,
//        poids: 9.9,
//        description: "Il naît avec une seule queue qui se divise en grandissant.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/37.png"
//    ),
//    Pokemon(
//        nom: "Miaouss",
//        types: [.normal],
//        taille: 40,
//        poids: 4.2,
//        description: "Il aime particulièrement les objets brillants.",
//        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/52.png"
//    )
//]
//
//struct PokemonView: View {
//    
//    @State private var filtresTypes: [TypePokemon] = []
//    
//    var body: some View {
//        
//        NavigationStack {
//            
//            ZStack {
//                
//                Color(red: 0.04, green: 0.09, blue: 0.13)
//                    .ignoresSafeArea()
//                
//                VStack {
//                    
//                    Text("Pokédex")
//                        .font(.largeTitle)
//                        .bold()
//                        .foregroundStyle(.white)
//                        .padding()
//                    
//                    ScrollView(.horizontal, showsIndicators: false) {
//                        
//                        HStack {
//                            
//                            Button("Tous") {
//                                filtresTypes = []
//                            }
//                            .foregroundStyle(.white)
//                            .padding(5)
//                            .background(filtresTypes.isEmpty ? .white.opacity(0.4) : .gray.opacity(0.4))
//                            .clipShape(RoundedRectangle(cornerRadius: 10))
//                            
//                            ForEach(TypePokemon.allCases, id: \.self) { type in
//                                
//                                Button(type.typeNom) {
//                                    
//                                    if filtresTypes.contains(type) {
//                                        filtresTypes.removeAll { $0 == type }
//                                    } else {
//                                        filtresTypes.append(type)
//                                    }
//                                    
//                                    //contains(type) : vérifie si le type est déjà sélectionné, removeAll { $0 == type } : retire le type du tableau, append(type) : ajoute le type au tableau.
//                                }
//                                .font(.headline)
//                                .foregroundStyle(.white)
//                                .padding(5)
//                                .background(filtresTypes.contains(type) ? type.typeCouleur : type.typeCouleur.opacity(0.4))
//                                .clipShape(RoundedRectangle(cornerRadius: 10))
//                                
//                            }
//                        }
//                        .padding(.horizontal)
//                    }
//                    
//                    ScrollView {
//                        
//                        VStack (spacing: 10){
//                            
//                            if pokemons.filter({ pokemon in
//                                filtresTypes.isEmpty ||
//                                filtresTypes.allSatisfy { pokemon.types.contains($0) }
//                            }).isEmpty {
//                                
//                                VStack (spacing: 10) {
//                                    
//                                    Text("Il n'existe aucun Pokémon de type")
//                                        .foregroundStyle(.white)
//                                        .font(.headline)
//                                        .multilineTextAlignment(.center)
//                                    
//                                    Text(filtresTypes.map { $0.typeNom }.joined(separator: " et "))
//                                        .font(.title2)
//                                        .bold()
//                                        .foregroundStyle(.red)
//                                        .multilineTextAlignment(.center)
//                                    
//                                }
//                                .padding()
//                                .frame(maxWidth: .infinity, maxHeight: .infinity)
//                                
//                                
//                            } else {
//                                
//                                ForEach(pokemons.filter { pokemon in
//                                    
//                                    filtresTypes.isEmpty ||
//                                    filtresTypes.allSatisfy { pokemon.types.contains($0) }
//                                    //allSatisfy vérifie que le Pokémon possède tous les types sélectionnés.
//                                
//                                }) { pokemon in
//                                    
//                                    NavigationLink {
//                                        
//                                        PokemonDetailView(pokemon: pokemon)
//                                        
//                                    } label: {
//                                        
//                                        HStack {
//                                            
//                                            VStack(alignment: .leading) {
//                                                
//                                                Text(pokemon.nom)
//                                                    .font(.headline)
//                                                    .bold()
//                                                    .foregroundStyle(.white)
//                                                    .padding(.bottom)
//                                                
//                                                HStack {
//                                                    
//                                                    ForEach(pokemon.types, id: \.self) { type in
//                                                        
//                                                        Text(type.typeNom)
//                                                            .font(.caption)
//                                                            .bold()
//                                                            .foregroundStyle(.white)
//                                                            .padding(.horizontal, 10)
//                                                            .padding(.vertical, 5)
//                                                            .background(type.typeCouleur)
//                                                            .clipShape(Capsule())
//                                                        
//                                                    }
//                                                }
//                                                
//                                            }
//                                            
//                                            Spacer()
//                                            
//                                            AsyncImage(url: URL(string: pokemon.imageURL)) { image in
//                                                
//                                                image
//                                                    .resizable()
//                                                    .scaledToFit()
//                                            } placeholder: {
//                                                
//                                                ProgressView()
//                                                
//                                            }
//                                            .frame(width: 90, height: 90)
//                                        }
//                                        .padding()
//                                        .background(pokemon.types[0].typeCouleur.opacity(0.5))
//                                        .clipShape(RoundedRectangle(cornerRadius: 15))
//                                    }
//                                    .buttonStyle(.plain)
//                                }
//                            }
//                        }
//                        .padding()
//                    }
//                }
//            }
//        }
//    }
//}
//
//#Preview {
//    PokemonView()
//}
