//
//  ViewModel3.swift
//  Desafio08
//
//  Created by Turma01-7 on 29/04/26.
//

import Foundation
import Combine

class ViewModel3: ObservableObject{
    
    @Published var personagens: [HP] = []
    
    private let service = Service()
    private var cancellables = Set<AnyCancellable>()
    
    func fetch() {
        guard let url = URL(string: "https://potterhead-api.vercel.app/api/houses/ravenclaw") else{
            return
        }
        service.fetchHP(url: url)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: {_ in}) { personagens in
                self.personagens = personagens
            }
            .store(in: &cancellables)
    }
}
