import SwiftUI
import MapKit

func updateLocation(locations: [Location], fishes: [Fish]) -> [Location] {
    var filter : [Location] = [];
    
    for fish in fishes{
        for location in locations{
            if fish.origin!.lowercased().contains(location.Country.lowercased()){
                filter.append(location)
            }
        }
    }
    let removeDuplicates = Array(Set(filter))

    return removeDuplicates.sorted(by: {$0.Country < $1.Country});
}

func findFishByLocation(fishes: [Fish], countryInput: String) -> [Fish] {
    var filter : [Fish] = [];
    var duplicates: [String] = []
    for fish in fishes{
        if fish.origin!.lowercased().contains(countryInput.lowercased()){
            if !duplicates.contains(fish.fishName){
                filter.append(fish)
            }
            duplicates.append(fish.fishName)
        }
    }
    
    return filter.sorted(by: {$0.fishName < $1.fishName});
}

struct Mapa: View {
    
    @State private var currentLocation = Location(_id: "0", _rev: "0", Country: "Australia", Latitude: -24.7761086, Longitude: 134.755)
        
    @StateObject var locations = ViewModelLocation()
    @StateObject var fishes = ViewModelFish()
    
    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion (
            center: CLLocationCoordinate2D(latitude: -24.7761086, longitude: 134.755),
            span: MKCoordinateSpan(latitudeDelta: 10, longitudeDelta: 10)
        )
    )
    
    @State private var showingSheet = false
    
    
    struct SheetView: View {
        @Environment(\.dismiss) var dismiss
        @State var pais: String = ""
        @State var fishes: [Fish] = []
        
        var body: some View {
            
            VStack {
                NavigationStack {
                    VStack{
                        List {
                            ForEach(findFishByLocation(fishes: fishes, countryInput: pais), id: \._id){
                                fish in
                                NavigationLink (destination: FishPage(
                                    name: fish.fishName,
                                    family: fish.family!,
                                    origin: fish.origin!,
                                    enviroment: fish.environment!,
                                    feeding: fish.feeding!,
                                    lifeSpan: fish.lifeSpan!,
                                    temperament: fish.temperament!
                                )) {
                                    Text(fish.fishName)
                                }
                            }.listRowBackground(Color.fundo)
                        }.scrollContentBackground(.hidden)
                            .navigationTitle($pais)
                    }.background(Color.fundo)
                }
            }
            Button("Retornar") {
                dismiss()
            }
        }
    }
    
    var body: some View {
        VStack {
            ZStack {
                
                Map(position: $position){
                    
                    ForEach(locations.locations, id: \._id) { e in
                        Annotation(e.Country, coordinate: CLLocationCoordinate2D(latitude: e.Latitude, longitude: e.Longitude)){
                            Image(systemName: "fish.fill")
                                .resizable()
                                .frame(width: 54, height: 44)
                                .foregroundColor(.blue)
                                .background(.clear)
                                .clipShape(Rectangle())
                        }
                        
                    }
                    
                }
                .onChange(of: currentLocation) { newValue in
                    withAnimation(.easeInOut(duration: 0.5)) {
                        position = MapCameraPosition.region(
                            MKCoordinateRegion (
                                center: CLLocationCoordinate2D(latitude: currentLocation.Latitude, longitude: currentLocation.Longitude),
                                span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
                            )
                        )
                    }
                }
                .zIndex(/*@START_MENU_TOKEN@*/1.0/*@END_MENU_TOKEN@*/)

                Picker("Selecione o País", selection: $currentLocation) {
                    ForEach(updateLocation(locations: locations.locations, fishes: fishes.cartas), id: \.self) { o in
                        Text(o.Country)
                    }
                }
                .onAppear(){
                    locations.fetch()
                    fishes.fetch()
                }
                .frame(width: 250, height: 50, alignment: .center)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.white)
                )
                .position(x: UIScreen.main.bounds.width / 2, y: 100)
                .zIndex(2.0)
                
                Button("🔍") {
                    showingSheet.toggle()
                    
                }
                .sheet(isPresented: $showingSheet) {
                    SheetView(pais: currentLocation.Country, fishes: fishes.cartas)
                }
                .position(x: 290, y: 100)
                .zIndex(2.0)
            }
            
        }
    }
}

#Preview {
    Mapa()
}
