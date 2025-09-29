import Foundation
import Combine

final class MockUFCFighterService {
    
    /// Returns raw Data from MMAFighters.json, filtered if search is provided
    func fetchFightersData(search: String? = nil) -> AnyPublisher<Data, Error> {
        fetchAllFightersData()
            .tryMap { data -> Data in
                let decoder = JSONDecoder()
                let response = try decoder.decode(FightersResponse.self, from: data)
                
                // If search string is empty or nil, return all fighters
                guard let query = search, !query.isEmpty else {
                    return data
                }
                
                // Filter by name (case-insensitive)
                let filtered = response.fighters.filter {
                    $0.name.lowercased().contains(query.lowercased())
                }
                
                let filteredResponse = FightersResponse(fighters: filtered)
                return try JSONEncoder().encode(filteredResponse)
            }
            .eraseToAnyPublisher()
    }
    
    /// Returns decoded [MMAFighter], filtered if search is provided
    func fetchFighters(search: String? = nil) -> AnyPublisher<[MMAFighter], Error> {
        fetchFightersData(search: search)
            .decode(type: FightersResponse.self, decoder: JSONDecoder())
            .map { $0.fighters }
            .eraseToAnyPublisher()
    }
    
    /// Helper: Load full JSON file (unfiltered)
    private func fetchAllFightersData() -> AnyPublisher<Data, Error> {
        Future<Data, Error> { promise in
            guard let url = Bundle.main.url(forResource: "MMAFighters", withExtension: "json") else {
                return promise(.failure(NSError(
                    domain: "MockUFCFighterService",
                    code: 404,
                    userInfo: [NSLocalizedDescriptionKey: "MMAFighters.json not found"]
                )))
            }
            
            do {
                let data = try Data(contentsOf: url)
                promise(.success(data))
            } catch {
                promise(.failure(error))
            }
        }
        .eraseToAnyPublisher()
    }
}
