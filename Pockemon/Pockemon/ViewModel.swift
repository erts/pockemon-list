//
//  ViewModel.swift
//  Pockemon
//
//  Created by Roman Tsymbaliuk on 01/12/2025.
//

import SwiftUI
import Combine



struct Pockemons: Decodable {
    let results: [Pockemon]
}

struct Pockemon: Decodable {
    let name: String
    let url: String
}


struct Sprites: Decodable {
    let back_default: String
}

struct PockemonPrifile: Decodable {
    let sprites: Sprites
}

struct PockemonViewData {
    let name: String
    let profileURLString: String
    let image: URL?
}

final class ViewModel: ObservableObject {
    
    @Published var items: [PockemonViewData] = []
    
    let httpClien: URLSession
    
    init(httpClien: URLSession = URLSession.shared) {
        self.httpClien = httpClien
    }
    
    func load() async {
        do {
            let url = URL(string: "https://pokeapi.co/api/v2/pokemon/")!
            let (data, _) = try await httpClien.data(from: url)
            let decodedResponse = try JSONDecoder().decode(Pockemons.self, from: data)
            
            for p in decodedResponse.results {
                let (profile, _) = try await self.httpClien.data(from: URL(string: p.url)!)
                let decodedProfile = try JSONDecoder().decode(PockemonPrifile.self, from: profile)
                let imageUrl = decodedProfile.sprites.back_default
                
                let pockemonViewData = PockemonViewData(name: p.name, profileURLString: p.url, image: URL(string: imageUrl))
                self.items.append(pockemonViewData)
            }
        } catch {
            print("\(error)")
        }
    }

}
