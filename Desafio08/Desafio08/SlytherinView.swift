//
//  SlytherinView.swift
//  Desafio08
//
//  Created by Turma01-7 on 29/04/26.
//

import SwiftUI

struct SlytherinView: View {
    
    @StateObject var viewModel = ViewModel4()
    
    var body: some View {
        NavigationStack {
            ScrollView{
                ZStack {
                    Color("fundo4")
                        .ignoresSafeArea()
                    VStack {
                        Image("slyt.tub")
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
    SlytherinView()
}
