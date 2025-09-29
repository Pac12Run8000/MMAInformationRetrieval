import Foundation
import Combine

final class FighterListViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var fighters: [MMAFighter] = []

    private let service = MockUFCFighterService()
    private var cancellables = Set<AnyCancellable>()

    func search() {
        service.fetchFighters(search: searchText)
            .receive(on: DispatchQueue.main)   // update UI on main thread
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        print("Error fetching fighters: \(error)")
                    }
                },
                receiveValue: { [weak self] fighters in
                    self?.fighters = fighters
                }
            )
            .store(in: &cancellables)
    }
}
