import Foundation
import SwiftData

/// One live event someone went to, with how they rated it and where it sits in their ranking.
@Model
final class Night {
    @Attribute(.unique) var id: UUID
    var kindRaw: String
    var title: String
    var venue: String
    var city: String
    var date: Date
    var bandRaw: String
    /// Score from 1 to 5 for each part of the night, keyed by the part's name from `EventKind.parts`.
    var partScores: [String: Int]
    var note: String
    /// File names of this night's photos, inside the app's media folder. See `MediaStore`.
    var photoFileNames: [String]
    /// Place in the ranking of nights of the same kind, 0 being the best.
    var rankPosition: Int

    init(
        id: UUID = UUID(), kind: EventKind, title: String, venue: String, city: String, date: Date,
        band: RankingBand, partScores: [String: Int] = [:], note: String = "", photoFileNames: [String] = [],
        rankPosition: Int = 0
    ) {
        self.id = id
        self.kindRaw = kind.rawValue
        self.title = title
        self.venue = venue
        self.city = city
        self.date = date
        self.bandRaw = band.rawValue
        self.partScores = partScores
        self.note = note
        self.photoFileNames = photoFileNames
        self.rankPosition = rankPosition
    }

    var kind: EventKind { EventKind(rawValue: kindRaw) ?? .concert }
    var band: RankingBand { RankingBand(rawValue: bandRaw) ?? .fine }
}
