//
//  Busca.swift
//  trabalhoFinal
//
//  Created by Turma01-1 on 23/06/25.
//

import SwiftUI


struct Busca: View {
    @StateObject var peixes = ViewModelFish()
    @State private var filtrado = ""
    
    var body: some View {
        VStack{
            NavigationStack {
            VStack {
                    List {
                        ForEach(searchResults, id: \._id){
                            pessoa in
                                NavigationLink (destination: FishPage(
                                    name: pessoa.fishName,
                                    family: pessoa.family!,
                                    enviroment: pessoa.environment!,
                                    feeding: pessoa.feeding!,
                                    lifeSpan: pessoa.lifeSpan!,
                                    temperament: pessoa.temperament!
                                )) {
                                    Text(pessoa.fishName)
                                }
                            }.listRowBackground(Color.fundo)
                        }.scrollContentBackground(.hidden)
                        .navigationTitle("Fish")
                    }.onAppear(){
                    peixes.fetch()
                    }.searchable(text: $filtrado).background(Color.fundo)
            }.ignoresSafeArea()
        }.ignoresSafeArea()
    }
    
    var searchResults: [Fish] {
        if filtrado.isEmpty {
            return peixes.cartas
        } else {
            return peixes.cartas.filter { $0.fishName.hasPrefix(filtrado) }
        }
    }
}

#Preview {
    Busca()
}

