//
//  ContentView.swift
//  Pockemon
//
//  Created by Roman Tsymbaliuk on 01/12/2025.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var viewModel = ViewModel()
    
    var body: some View {
        List(viewModel.items, id: \.profileURLString) { pockemon in
            HStack {
                AsyncImage(url: pockemon.image)
                Spacer()
                Text(pockemon.name)
            }
            .task {
                print("\(pockemon.name)")
            }
        }
        .task {
            await viewModel.load()
        }
    }
}

#Preview {
    ContentView()
}
