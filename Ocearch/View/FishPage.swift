import Foundation
import SwiftUI




struct FishPage: View {
    @State var name: String = ""
    @State var family: String = ""
    @State var origin: String = ""
    @State var enviroment: String = ""
    @State var feeding: String = ""
    @State var lifeSpan: String = ""
    @State var temperament: String = ""
    @State var url: String = ""
    
    @StateObject var imagem = ViewModelImage()
    
    var body: some View {
        
        
        ZStack{
            Color.fundo.ignoresSafeArea()
            VStack {
                AsyncImage(url: URL(string: findFishImage(fishes: imagem.img, name: name))){ phase in
                    switch phase {
                    case .failure:
                        Image(systemName: "fish.circle.fill").resizable()
                    case .success(let image):
                        image
                            .resizable()
                            .clipShape(Circle())
                    default:
                        ProgressView()
                    }
                }
                .frame(width: 200, height: 200)
                .clipShape(.rect(cornerRadius: 25))
                
                Text(name).font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
                VStack (alignment: .leading){
                    Text("Family: \(family)")
                    Text("Origin: \(origin)")
                    Text("Enviroment \(enviroment)")
                    Text("Feeding: \(feeding)")
                    Text("Life Span: \(lifeSpan)")
                    Text("Temperament: \(temperament)")
                }.padding()
                    .onAppear(){
                        imagem.fetch()
                }
            }.ignoresSafeArea()
        }
        
    }
    func findFishImage(fishes: [FishImage], name: String) -> String {
        for fish in imagem.img{
            if fish.fishName! == name{
                return fish.imageUrl!
            }
        }
        return "";
    }
}

#Preview {
    FishPage()
}

