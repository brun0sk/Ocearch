import Foundation

class ViewModelLocation: ObservableObject {
    
    @Published var locations: [Location] = []
        
    func fetch(){
        guard let url = URL(string: "http://192.168.128.28:1880/ocearch_get_loc/") else {
            return
        }
        
        let task = URLSession.shared.dataTask(with: url){ [weak self] data, _, error in
            guard let data = data, error == nil else{
                return
            }
            
            do{
                let parsed = try JSONDecoder().decode([Location].self, from: data)
                
                DispatchQueue.main.async {
                    self?.locations = parsed
                }
            } catch {
                print(error)
            }
        }
        task.resume()
    }
}
