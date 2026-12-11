//
//  PokemonViewModel.swift
//  projet
//
//  Created by Apprenant 29 on 25/11/2026.
//

import SwiftUI
import Observation

@Observable
final class PokemonViewModel {
    
    //class PokemonViewModel : crée une classe qui va gérer les données de notre app, @Observable : indique à SwiftUI que les propriétés de cette classe peuvent être observées
    
    var filtresTypes: [TypePokemon] = []
    
//    private var listePokemons: [Pokemon] = pokemons
    
    //filtresTypes : contient les types sélectionnés par l'utilisateur, listePokemons : contient la liste des Pokémon, plus besoin vu que SwiftData s'en occupe
    
    //func afficher les pokemons filtré
    //On transmet directement la liste récupérée par SwiftData à notre fonction de filtrage.
    func filtrerPokemons(pokemons: [Pokemon]) -> [Pokemon] {

        return pokemons.filter { pokemon in
            
                filtresTypes.isEmpty || //si aucun type n'est selectionné on conserve tous les pokemons
                filtresTypes.allSatisfy { pokemon.types.contains($0) } //vérifie que chaque type sélectionné par l'user est présent dans les types de pokemons
            }
    }
    
    //func pour ma pokemonView, choix du type dans le filtre
    
    func ajouterOuRetirerFiltre(type: TypePokemon) {

        if filtresTypes.contains(type) {
            filtresTypes.removeAll { $0 == type }

        } else {
            filtresTypes.append(type)
        }
    }
    //contains(type) : vérifie si le type est déjà sélectionné, removeAll { $0 == type } : retire le type sélectionné du tableau, append(type) : ajoute le type au tableau.
}
