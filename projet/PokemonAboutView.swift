//
//  PokemonAboutView.swift
//  projet
//
//  Created by Apprenant 29 on 25/11/2026.
//

import SwiftUI

struct PokemonAboutView: View {
    
    var pokemon: Pokemon
    
    var body: some View {

        ScrollView {
            
            VStack (alignment: .leading, spacing: 15){
                
                Text("A propros")
                    .font(.headline)
                    .bold()
                    .foregroundStyle(.white)
                
                HStack {
                    
                    Text("Types: ")
                        .bold()
                        .foregroundStyle(.white)
                    
                    ForEach(pokemon.types, id: \.self) { type in
                        
                        Text(type.typeNom)
                            .font(.caption)
                            .bold()
                            .foregroundStyle(.white)
                            .padding(.horizontal, 15)
                            .padding(.vertical, 5)
                            .background(type.typeCouleur.opacity(0.5))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        
                    }
                }
                
                HStack (spacing: 30) {
                    
                    HStack (spacing: 5){
                        
                        Text("Taille :")
                            .bold()
                            .foregroundStyle(.white)
                        Text("\(pokemon.taille) cm")
                            .foregroundStyle(.white.opacity(0.7))
                        
                    }
                    
                    HStack (spacing: 5){
                        
                        Text("Poids :")
                            .bold()
                            .foregroundStyle(.white)
                        Text(String(format: "%.1f kg", pokemon.poids))
                            .foregroundStyle(.white.opacity(0.7))
                        
                    }
                    
                }
                .font(.headline)
                    
                VStack (alignment: .leading, spacing: 5){
                    
                    Text("Description :")
                        .font(.headline)
                        .bold()
                        .foregroundStyle(.white)
                    
                    Text(pokemon.descriptionPokemon)
                        .font(.title3)
                        .foregroundStyle(.white.opacity(0.7))
                        .lineSpacing(8)
                }
            }
            .padding(.horizontal, 30)
            .padding(.top, 35)
            .padding(.bottom, 40)
            .frame(maxWidth: .infinity, alignment: .leading)
            
        }
        .background(Color(red: 0.04, green: 0.09, blue: 0.13))
        .clipShape(UnevenRoundedRectangle(topLeadingRadius: 40, topTrailingRadius: 40))
        .ignoresSafeArea()
        
    }
}
