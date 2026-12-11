//
//  projetApp.swift
//  projet
//
//  Created by Apprenant 29 on 24/11/2026.
//

import SwiftUI
import SwiftData

@main
struct projetApp: App {
    var body: some Scene {
        WindowGroup {
            
            TabView {
                
                PokemonView()
                    .tabItem {
                        Image(systemName: "list.bullet.below.rectangle")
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
        
    }
}
