//import SwiftUI
//
//struct PokemonDetailView: View {
//    
//    var pokemon: Pokemon
//    
//    var body: some View {
//        
//        ZStack {
//            
//            pokemon.types[0].typeCouleur.opacity(0.5)
//                .ignoresSafeArea()
//            
//            VStack (spacing: 0) {
//                
//                VStack (alignment: .leading, spacing: 10) {
//                    
//                    Text(pokemon.nom)
//                        .font(.largeTitle)
//                        .bold()
//                        .foregroundStyle(.white)
//                    
//                    HStack {
//                        
//                        ForEach(pokemon.types, id: \.self) { type in
//                            
//                            Text(type.typeNom)
//                                .font(.headline)
//                                .bold()
//                                .foregroundStyle(.white)
//                                .padding(.horizontal, 15)
//                                .padding(.vertical, 5)
//                                .background(type.typeCouleur)
//                                .clipShape(RoundedRectangle(cornerRadius: 10))
//                        }
//                    }
//                    
//                    Spacer()
//                    
//                    AsyncImage(url: URL(string: pokemon.imageURL)) { image in
//                        
//                        image
//                            .resizable()
//                            .scaledToFit()
//                        
//                    } placeholder: {
//                        
//                        ProgressView()
//                            .tint(.white)
//                    }
//                    .frame(maxWidth: .infinity)
//                    .frame(height: 280)
//                    
//                    Spacer()
//                    
//                }
//                .padding(.horizontal, 20)
//                .padding(.top, 20)
//                
//                ScrollView {
//
//                    VStack (alignment: .leading, spacing: 15){
//
//                        Text("A propros")
//                            .font(.headline)
//                            .bold()
//                            .foregroundStyle(.white)
//
//                        HStack {
//
//                            Text("Types: ")
//                                .bold()
//                                .foregroundStyle(.white)
//
//                            ForEach(pokemon.types, id: \.self) { type in
//
//                                Text(type.typeNom)
//                                    .font(.caption)
//                                    .bold()
//                                    .foregroundStyle(.white)
//                                    .padding(.horizontal, 15)
//                                    .padding(.vertical, 5)
//                                    .background(type.typeCouleur.opacity(0.5))
//                                    .clipShape(RoundedRectangle(cornerRadius: 10))
//
//                            }
//                        }
//
//                        HStack (spacing: 30) {
//
//                            HStack (spacing: 5){
//
//                                Text("Taille :")
//                                    .bold()
//                                    .foregroundStyle(.white)
//                                Text("\(pokemon.taille) cm")
//                                    .foregroundStyle(.white.opacity(0.7))
//
//                            }
//
//                            HStack (spacing: 5){
//
//                                Text("Poids :")
//                                    .bold()
//                                    .foregroundStyle(.white)
//                                Text(String(format: "%.1f kg", pokemon.poids))
//                                    .foregroundStyle(.white.opacity(0.7))
//
//                            }
//
//                        }
//                        .font(.headline)
//
//                        VStack (alignment: .leading, spacing: 5){
//
//                            Text("Description :")
//                                .font(.headline)
//                                .bold()
//                                .foregroundStyle(.white)
//
//                            Text(pokemon.description)
//                                .font(.title3)
//                                .foregroundStyle(.white.opacity(0.7))
//                                .lineSpacing(8)
//                        }
//                    }
//                    .padding(.horizontal, 30)
//                    .padding(.top, 35)
//                    .padding(.bottom, 40)
//                    .frame(maxWidth: .infinity, alignment: .leading)
//
//                }
//                .background(Color(red: 0.04, green: 0.09, blue: 0.13))
//                .clipShape(UnevenRoundedRectangle(topLeadingRadius: 40, topTrailingRadius: 40))
//                .ignoresSafeArea()
//            }
//        }
//    }
//}
//
//
//#Preview {
//    NavigationStack {
//        PokemonDetailView(pokemon: pokemons[0])
//    }
//}
