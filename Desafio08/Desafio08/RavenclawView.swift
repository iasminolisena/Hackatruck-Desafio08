//
//  RavenclawView.swift
//  Desafio08
//
//  Created by Turma01-7 on 29/04/26.
//

import SwiftUI

struct RavenclawView: View {
    
    @StateObject var viewModel = ViewModel3()
    
    var body: some View {
        NavigationStack {
            ScrollView{
                ZStack {
                    Color("fundo3")
                        .ignoresSafeArea()
                    VStack {
                        Image("rave.tub")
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
                                        .foregroundStyle(.black)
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
    RavenclawView()
}
