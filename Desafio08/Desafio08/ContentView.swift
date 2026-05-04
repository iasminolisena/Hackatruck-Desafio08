//
//  ContentView.swift
//  Desafio08
//
//  Created by Turma01-7 on 28/04/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var cor = 0
    
    var body: some View {
        TabView {
            GryffindorView()
                .badge(0)
                .tabItem {
                    Label("Gryffindor", systemImage: "")
                    
                }
            
            HufflepuffView()
                .badge(0)
                .tabItem {
                    Label("Hufflepuff", systemImage: "")
                }
            
            RavenclawView()
                .badge(0)
                .tabItem {
                    Label("Ravenclaw", systemImage: "")
                }
            
            SlytherinView()
                .badge(0)
                .tabItem {
                    Label("Slytherin", systemImage: "")
                }
        }
        .accentColor(.black)
        }
    }

#Preview {
    ContentView()
}
