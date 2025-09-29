import SwiftUI

struct ContentView: View {
    @StateObject private var vm = FighterListViewModel()

    var body: some View {
        NavigationView {
            VStack {
                TextField("Search fighters...", text: $vm.searchText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                Button("Search") {
                    vm.search()
                }
                .padding(.bottom)

                List(vm.fighters, id: \.name) { fighter in
                    VStack(alignment: .leading) {
                        Text(fighter.name)
                            .font(.headline)
                        Text("\(fighter.record) • \(fighter.fightTeam) • \(fighter.country)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("UFC Fighters")
        }
    }
}
