import SwiftUI

struct ContentView: View {
    init() {
        UITabBar.appearance().backgroundColor = UIColor.fundo
        UITabBar.appearance().unselectedItemTintColor = UIColor.black
   }
    @State var selection: Int = 2
    var body: some View {
        TabView(selection: $selection){
            Group{
                Busca().tabItem { Label("Buscar", systemImage: "magnifyingglass") }.tag(1)
                Info().tabItem { Label("Peixe", systemImage: "fish.fill") }.tag(2)
                Mapa().tabItem { Label("Mapa", systemImage: "map.fill") }.tag(3)
                
            }
        }.tint(.orange)
    }
}
#Preview {
    ContentView()
}
