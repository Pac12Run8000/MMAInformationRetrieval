import Foundation

struct MMAFighter: Codable {
    let name: String
    let fightTeam: String
    let country: String
    let record: String
    let age: Int
}

struct FightersResponse: Codable {
    let fighters: [MMAFighter]
}
