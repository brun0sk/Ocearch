import Foundation

struct Fish: Codable {
    let _id: String
    let rev: String
    let fishName: String
    let family: String?
    let origin: String?
    let environment: String?
    let feeding: String?
    let lifeSpan: String?
    let temperament: String?

    enum CodingKeys: String, CodingKey {
        case _id = "_id"
        case rev = "_rev"
        case fishName = "Fish Name"
        case family = "Family"
        case origin = "Origin"
        case environment = "Environment"
        case feeding = "Feeding"
        case lifeSpan = "Life Span"
        case temperament = "Temperament"
    }
}
