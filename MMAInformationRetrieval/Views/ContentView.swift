import SwiftUI
import Combine

let service = MockUFCFighterService()
var cancellables = Set<AnyCancellable>()

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .onAppear {
            service.fetchFighters(search: "Na")
                .sink(
                    receiveCompletion: { completion in
                        switch completion {
                        case .finished:
                            print("Loaded fighters successfully")
                        case .failure(let error):
                            print("Error: \(error)")
                        }
                    },
                    receiveValue: { fighters in
                        fighters.forEach { fighter in
                            print("\(fighter.name) – \(fighter.record)")
                        }
                    }
                )
                .store(in: &cancellables)
        }
    }
}


