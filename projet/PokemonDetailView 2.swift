import SwiftUI
import SwiftData

struct PokemonDetailView: View {
    
    var pokemon: Pokemon
    
    @Environment(\.modelContext) private var context
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        
        ZStack {
            
            pokemon.types[0].typeCouleur.opacity(0.5)
                .ignoresSafeArea()
            
            VStack (spacing: 0) {
                
//                HStack {
//
//                    Spacer()
//
//                    Button {
//                        context.delete(pokemon)
//                        dismiss()
//                    } label: {
//                        Image(systemName: "trash")
//                            .font(.title2)
//                            .foregroundStyle(.red)
//                            .padding(12)
//                            .background(Color(red: 0.04, green: 0.09, blue: 0.13))
//                            .clipShape(RoundedRectangle(cornerRadius: 12))
//                    }
//                }
//                .padding(.horizontal, 20)
//                .padding(.top, 10)
                
                VStack (alignment: .leading, spacing: 10) {
                    
                    
                    HStack {
                        Text(pokemon.nom)
                            .font(.largeTitle)
                            .bold()
                            .foregroundStyle(.white)

                            Spacer()

                            Button {
                                context.delete(pokemon)
                                dismiss()
                            } label: {
                                Image(systemName: "trash")
                                    .font(.title2)
                                    .foregroundStyle(.red)
                                    .padding(12)
                                    .background(Color(red: 0.04, green: 0.09, blue: 0.13))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .padding(.horizontal)
                        
                        
                        
                    }
                    
                    HStack {
                        
                        ForEach(pokemon.types, id: \.self) { type in
                            
                            Text(type.typeNom)
                                .font(.headline)
                                .bold()
                                .foregroundStyle(.white)
                                .padding(.horizontal, 15)
                                .padding(.vertical, 5)
                                .background(type.typeCouleur)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                    
                    Spacer()
                    
                    AsyncImage(url: URL(string: pokemon.imageURL)) { image in
                        
                        image
                            .resizable()
                            .scaledToFit()
                        
                    } placeholder: {
                        
                        ProgressView()
                            .tint(.white)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                    
                    Spacer()
                    
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                
                PokemonAboutView(pokemon: pokemon)
                //Le premier pokemon correspond au nom du paramètre attendu par PokemonAboutView, Le deuxième pokemon correspond à la variable déjà présente dans PokemonDetailView
                
            }
        }
    }
}


#Preview {
    NavigationStack {
        PokemonDetailView(pokemon: pokemons[0])
    }
}
