//
//  GryffindorView.swift
//  Desafio08
//
//  Created by Turma01-7 on 28/04/26.
//

import SwiftUI

struct GryffindorView: View {
    
    @StateObject var viewModel = ViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView{
                ZStack {
                    Color("fundo")
                        .ignoresSafeArea()
                    VStack {
                        Image("grinf.tub")
                            .resizable()
                            .scaledToFit()
                            .ignoresSafeArea()
                        Spacer()
                        ForEach(viewModel.personagens){ personagem in
                            NavigationLink(destination: PersonView(harryPotter: personagem)) {
                                HStack() {
                                    
                                    AsyncImage(url: URL(string: personagem.image!)){
                                        image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    .frame(width: 100, height: 100)
                                    .clipShape(Circle())
                                    
                                Text(personagem.name!)
                                        .foregroundStyle(.yellow)
                                        .padding(.horizontal)
                                Spacer()
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                    }
                    
                }
            }
            .ignoresSafeArea()
        }.onAppear(){
            viewModel.fetch()
        }
    }
}

#Preview {
    GryffindorView()
}
