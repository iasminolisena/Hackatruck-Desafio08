//
//  Service.swift
//  Desafio08
//
//  Created by Turma01-7 on 28/04/26.
//

import Foundation
import Combine

struct Service{
    func fetchHP(url: URL) -> AnyPublisher<[HP], Error>{
        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [HP].self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
}
