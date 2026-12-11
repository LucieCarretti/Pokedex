//
//  ContentView.swift
//  projet
//
//  Created by Apprenant 29 on 24/11/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            
            ScrollView {
                
                VStack(alignment: .leading, spacing: 20) {
                    
                    ZStack (alignment: .topLeading){
                        
                        LinearGradient(colors: [Color(red: 0.39, green: 0.31, blue: 0.96), Color(red: 0.75, green: 0.16, blue: 0.87)], startPoint: .leading, endPoint: .trailing)
                        
                        Image(systemName: "bird.fill")
                            .font(.system(size: 150))
                            .foregroundStyle(.white.opacity(0.2))
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
                        
                        VStack(alignment: .leading, spacing: 20) {
                            
                            Spacer()
                            
                            HStack{
                                
                                Image(systemName: "sparkles")
                                Text("MASTERCLASS")
                                
                            }
                            .font(.headline)
                            .padding(8)
                            .background(.white.opacity(0.3))
                            .cornerRadius(30)
                            
                            Text("Layout SwiftUI")
                                .font(.largeTitle)
                                .bold()
                            
                            HStack {
                                
                                Image(systemName: "mappin.and.ellipse")
                                Text("Distanciel")
                                Image(systemName: "clock.fill")
                                Text("11:40")
                            }
                                .font(.title3)
                        }
                        .foregroundStyle(.white)
                        .padding(25)
                        
                    }
                    .frame(height: 250)
                    .cornerRadius(35)
                    
                    HStack {
                        
                        VStack {
                            
                            Text("4.9")
                                .font(.headline)
                                .bold()
                            
                            HStack {
                                
                                Image(systemName: "star.fill")
                                    .foregroundStyle(.yellow)
                                Text("Avis")
                                    .foregroundStyle(.gray)
                                
                            }
                            
                        }
                        
                        Spacer()
                        
                        Divider()
                            .frame(height: 60)
                        Spacer()
                        
                        VStack {
                            
                            Text("1h")
                                .font(.headline)
                                .bold()
                            Text("Durée")
                                .foregroundStyle(.gray)
                            
                        }
                        
                        Spacer()
                        
                        Divider()
                            .frame(height: 60)
                        
                        Spacer()
                        
                        VStack {
                            
                            Text("Extended")
                                .font(.headline)
                                .bold()
                                .foregroundStyle(.purple)
                            Text("Niveau")
                                .foregroundStyle(.gray)
                            
                        }
                        
                    }
                    .padding(15)
                    .background(Color(.systemGray6))
                    .cornerRadius(25)
                    
                    VStack (alignment: .leading){
                        
                        Text("Au programme")
                            .font(.title2)
                            .bold()
                        
                        HStack {
                            
                            Image(systemName: "square.stack.3d.up.fill")
                                .font(.largeTitle)
                                .foregroundStyle(.purple)
                                .frame(width: 70, height: 70)
                                .background(.purple.opacity(0.1))
                                .cornerRadius(25)
                            
                            VStack (alignment: .leading) {
                            
                                Text("Les conteneurs")
                                    .font(.headline)
                                    .bold()
                                Text("VStack, HStack, ZStack et Spacer")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                    
                            }
                            
                            Spacer()
                            
                            Text("30 mn")
                                .padding(10)
                                .background(Color(.systemGray5))
                                .cornerRadius(25)
                            
                        }
                        
                        HStack {
                            
                            Image(systemName: "paintbrush.pointed.fill")
                                .font(.largeTitle)
                                .foregroundStyle(.pink)
                                .frame(width: 70, height: 70)
                                .background(.pink.opacity(0.1))
                                .cornerRadius(25)
                            
                            VStack (alignment: .leading) {
                            
                                Text("Les conteneurs")
                                    .font(.headline)
                                    .bold()
                                Text("VStack, HStack, ZStack et Spacer")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                    
                            }
                            
                            Spacer()
                            
                            Text("30 mn")
                                .padding(10)
                                .background(Color(.systemGray5))
                                .cornerRadius(25)
                            
                        }
                    }
                    
                    HStack {
                        
                        Image(systemName: "person.crop.circle")
                            .font(.system(size: 65))
                            .foregroundStyle(.purple)
                        
                        VStack (alignment: .leading) {
                            
                            Text("Animé par José et Aurélien")
                                .font(.headline)
                            Text("Formateur AFP")
                                .foregroundStyle(.gray)
                            
                        }
                        
                        Spacer()
                        
                        Image(systemName: "checkmark.seal.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.blue)
                            
                    }
                    .padding(10)
                    .overlay(RoundedRectangle(cornerRadius: 25).stroke(Color.gray.opacity(0.4), lineWidth: 1))
                    
                    Spacer()
                    
                }
                
                
            
                HStack {
                    
                    Image(systemName: "calendar.badge.plus")
                    Text("Je participe")
                        .font(.headline)
                        .bold()
                    
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(20)
                .background(.purple)
                .cornerRadius(25)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                
            }
            .background(.white)
            .ignoresSafeArea()
        }
        .padding()

    }
}

#Preview {
    ContentView()
}
