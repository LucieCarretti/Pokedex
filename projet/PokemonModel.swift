//
//  PokemonModel.swift
//  projet
//
//  Created by Apprenant 29 on 26/11/2026.
//

import SwiftUI
import SwiftData

@Model
final class Pokemon {
    
    var id = UUID()
    
    var nom: String
    var types: [TypePokemon]
    var taille: Int
    var poids: Double
    var descriptionPokemon: String
    var imageURL: String
    
    init(
        nom: String,
        types: [TypePokemon],
        taille: Int,
        poids: Double,
        descriptionPokemon: String,
        imageURL: String
    ) {
        self.id = UUID()
        self.nom = nom
        self.types = types
        self.taille = taille
        self.poids = poids
        self.descriptionPokemon = descriptionPokemon
        self.imageURL = imageURL
    }
}

enum TypePokemon: String, CaseIterable, Codable {
    
    case plante, poison, feu, eau, insecte
    case normal, vol, electrique, sol, roche
    case combat, psy, tenebres, spectre, acier
    case glace, dragon, fee
    
    var typeNom: String {
        
        switch self {
            
        case .plante:
            return "Plante"
        case .poison:
            return "Poison"
        case .feu:
            return "Feu"
        case .eau:
            return "Eau"
        case .insecte:
            return "Insecte"
        case .normal:
            return "Normal"
        case .vol:
            return "Vol"
        case .electrique:
            return "Électrik"
        case .sol:
            return "Sol"
        case .roche:
            return "Roche"
        case .combat:
            return "Combat"
        case .psy:
            return "Psy"
        case .tenebres:
            return "Ténèbres"
        case .spectre:
            return "Spectre"
        case .acier:
            return "Acier"
        case .glace:
            return "Glace"
        case .dragon:
            return "Dragon"
        case .fee:
            return "Fée"
        }
    }
    
    var typeCouleur: Color {
        
        switch self {
           
        case .plante:
            return Color.plante
        case .poison:
            return Color.poison
        case .feu:
            return Color.feu
        case .eau:
            return Color.eau
        case .insecte:
            return Color.insecte
        case .normal:
            return Color.normal
        case .vol:
            return Color.vol
        case .electrique:
            return Color.electrik
        case .sol:
            return Color.sol
        case .roche:
            return Color.roche
        case .combat:
            return Color.combat
        case .psy:
            return Color.psy
        case .tenebres:
            return Color.tenebres
        case .spectre:
            return Color.spectre
        case .acier:
            return Color.acier
        case .glace:
            return Color.glace
        case .dragon:
            return Color.dragon
        case .fee:
            return Color.fee
        }
    }
}

let pokemons: [Pokemon] = [
    Pokemon(
        nom: "Bulbizarre",
        types: [.plante, .poison],
        taille: 70,
        poids: 6.9,
        descriptionPokemon: "Un étrange bulbe pousse sur son dos depuis sa naissance.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/1.png"
    ),
    Pokemon(
        nom: "Salamèche",
        types: [.feu],
        taille: 60,
        poids: 8.5,
        descriptionPokemon: "La flamme au bout de sa queue indique son état de santé.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/4.png"
    ),
    Pokemon(
        nom: "Carapuce",
        types: [.eau],
        taille: 50,
        poids: 9,
        descriptionPokemon: "Il se protège grâce à sa carapace.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/7.png"
    ),
    Pokemon(
        nom: "Chenipan",
        types: [.insecte],
        taille: 30,
        poids: 2.9,
        descriptionPokemon: "Il possède de petites pattes qui lui permettent de grimper.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/10.png"
    ),
    Pokemon(
        nom: "Coconfort",
        types: [.insecte, .poison],
        taille: 60,
        poids: 10,
        descriptionPokemon: "Il attend patiemment son évolution dans son cocon.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/14.png"
    ),
    Pokemon(
        nom: "Rondoudou",
        types: [.normal, .fee],
        taille: 50,
        poids: 5.5,
        descriptionPokemon: "Sa chanson peut endormir ceux qui l'écoutent.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/39.png"
    ),
    Pokemon(
        nom: "Roucool",
        types: [.normal, .vol],
        taille: 30,
        poids: 1.8,
        descriptionPokemon: "Il vole souvent près des villes et des forêts.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/16.png"
    ),
    Pokemon(
        nom: "Rattata",
        types: [.normal],
        taille: 30,
        poids: 3.5,
        descriptionPokemon: "Il possède des dents très solides qui poussent constamment.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/19.png"
    ),
    Pokemon(
        nom: "Pikachu",
        types: [.electrique],
        taille: 40,
        poids: 6,
        descriptionPokemon: "Il stocke de l'électricité dans ses joues.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/25.png"
    ),
    Pokemon(
        nom: "Mélofée",
        types: [.fee],
        taille: 60,
        poids: 7.5,
        descriptionPokemon: "On raconte qu'il apparaît les nuits de pleine lune.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/35.png"
    ),
    Pokemon(
        nom: "Goupix",
        types: [.feu],
        taille: 60,
        poids: 9.9,
        descriptionPokemon: "Il naît avec une seule queue qui se divise en grandissant.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/37.png"
    ),
    Pokemon(
        nom: "Miaouss",
        types: [.normal],
        taille: 40,
        poids: 4.2,
        descriptionPokemon: "Il aime particulièrement les objets brillants.",
        imageURL: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/52.png"
    )
]
