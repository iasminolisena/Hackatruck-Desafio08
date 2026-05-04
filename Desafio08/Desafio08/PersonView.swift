//
//  PersonView.swift
//  Desafio08
//
//  Created by Turma01-7 on 28/04/26.
//

import SwiftUI

struct PersonView: View {
    
    @State var harryPotter: HP
    var body: some View {
        ZStack{
            Image("grinf.tub")
                .resizable()
                .scaledToFill()
                .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                .ignoresSafeArea()
                .opacity(0.5)
            VStack{
                AsyncImage(url: URL(string: harryPotter.image!)){
                    image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 250, height: 250)
                .clipShape(Circle())
                
                Text("""
                Casa: \(harryPotter.house ?? "")
                Nome: \(harryPotter.name ?? "")
                Nascimento: \(harryPotter.dateOfBirth ?? "")
                Olhos: \(harryPotter.eyeColour ?? "")
                """)
                .foregroundStyle(.white)
                .padding(10)
                .background(Color("fundo"))
                .cornerRadius(10)
                .font(.system(size: 20))
                Spacer()
                
            }
            
        }
    }
}

#Preview {
    PersonView(harryPotter: HP(id: "", name: "", alternate_names: [], species: "", gender: "", house: "", dateOfBirth: "", yearOfBirth: 0, wizard: false, ancestry: "", eyeColour: "", hairColour: "", wand: Wand(wood: "", core: "",length: 0),patronus: "", hogwartsStudent: false, hogwartsStaff: false, actor: "", alternate_actors: [], alive: false, image: ""))
}
