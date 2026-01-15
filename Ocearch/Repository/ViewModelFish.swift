import Foundation

class ViewModelFish: ObservableObject {
    
    @Published var cartas: [Fish] = []
        
    func fetch(){
        guard let url = URL(string: "http://192.168.128.28:1880/ocearch_get_fish/") else {
            return
        }
        
        let task = URLSession.shared.dataTask(with: url){ [weak self] data, _, error in
            guard let data = data, error == nil else{
                return
            }
            
            do{
                let parsed = try JSONDecoder().decode([Fish].self, from: data)
                
                DispatchQueue.main.async {
                    self?.cartas = parsed
                }
            } catch {
                print(error)
            }
        }
        task.resume()
    }
}
