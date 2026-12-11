//
//  PokemonFormView.swift
//  projet
//
//  Created by Apprenant 29 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct PokemonFormView: View {
    
    //accéder et fermer le formulaire
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    //recuperer les données saisie
    @State private var nom = ""
    @State private var typesSelectionnes: [TypePokemon] = []
    @State private var taille = 0
    @State private var poids = 0.0
    @State private var descriptionPokemon = ""
    @State private var imageURL = ""

    var body: some View {
        Form {
            TextField("Nom du Pokémon", text: $nom)

            Section("Types du Pokémon") {
                
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 90))]) {
                    ForEach(TypePokemon.allCases, id: \.self) { type in

                        Button {
                            if typesSelectionnes.contains(type) {
                                typesSelectionnes.removeAll { $0 == type }
                                //vérifie si le type existe deja dans le tableau
                            } else {
                                typesSelectionnes.append(type)
                            }
                        } label: {
                            Text(type.typeNom)
                                .font(.caption)
                                .bold()
                                .foregroundStyle(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .frame(maxWidth: .infinity)
                                .background(
                                    typesSelectionnes.contains(type)
                                    ? type.typeCouleur
                                    : type.typeCouleur.opacity(0.4)
                                )
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            HStack {
                
                Image(systemName: "ruler")
                    .foregroundStyle(.red)

                TextField("Taille", value: $taille, format: .number)
                    .keyboardType(.numberPad)

                Text("cm")
                    .foregroundStyle(.secondary)
            }

            HStack {
                    
                Image(systemName: "scalemass")
                    .foregroundStyle(.orange)

                TextField("Poids", value: $poids, format: .number)
                    .keyboardType(.decimalPad)

                Text("kg")
                    .foregroundStyle(.secondary)
            }

            TextField("Description", text: $descriptionPokemon, axis: .vertical)

            TextField("URL de l'image", text: $imageURL)
            
            Button("Ajouter le Pokémon") {
                let nouveauPokemon = Pokemon(
                    nom: nom,
                    types: typesSelectionnes,
                    taille: taille,
                    poids: poids,
                    descriptionPokemon: descriptionPokemon,
                    imageURL: imageURL
                )

                context.insert(nouveauPokemon)
                dismiss()
                //ajoute mon nouvel objet Pokemon dans Swift Date et ferme le formulaire
            }
            .disabled(nom.isEmpty || typesSelectionnes.isEmpty)
            //bouton désactiver si le nom ou le type est vide
        }
    }
}

#Preview {
    PokemonFormView()
}
