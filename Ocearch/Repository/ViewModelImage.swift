//
//  ViewModelImage.swift
//  Ocearch
//
//  Created by Turma01-23 on 26/06/25.
//

import Foundation

class ViewModelImage: ObservableObject {
    
    @Published var img: [FishImage] = []
        
    func fetch(){
        guard let url = URL(string: "http://192.168.128.28:1880/get_image/") else {
            return
        }
        
        let task = URLSession.shared.dataTask(with: url){ [weak self] data, _, error in
            guard let data = data, error == nil else{
                return
            }
            
            do{
                let parsed = try JSONDecoder().decode([FishImage].self, from: data)
                
                DispatchQueue.main.async {
                    self?.img = parsed
                }
            } catch {
                print(error)
            }
        }
        task.resume()
    }
}
