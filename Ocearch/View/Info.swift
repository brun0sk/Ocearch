import SwiftUI

struct Info: View {
    
    var body: some View {
        ZStack{Color.cor.ignoresSafeArea()
            VStack {
                HStack {
                    Text("OCEARCH").font(.largeTitle.bold())
                    Text("by:")
                }
                Text("Bruno Kishibe")
                Text("Erick Leandro")
                Text("João Antonio")
            }.padding()
        }
    }
}
#Preview {
    Info()
}
