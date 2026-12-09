import Foundation

/// The kinds of live event v1 logs. Each kind rates a different set of parts of the night.
enum EventKind: String, Codable, CaseIterable, Identifiable {
    case concert, festival, comedy, theatre

    var id: String { rawValue }

    var label: String {
        switch self {
        case .concert: "Concert"
        case .festival: "Festival"
        case .comedy: "Comedy"
        case .theatre: "Theatre"
        }
    }

    var singular: String {
        switch self {
        case .concert: "concert"
        case .festival: "festival"
        case .comedy: "comedy show"
        case .theatre: "play"
        }
    }

    var plural: String {
        switch self {
        case .concert: "concerts"
        case .festival: "festivals"
        case .comedy: "comedy shows"
        case .theatre: "plays"
        }
    }

    var parts: [String] {
        switch self {
        case .concert: ["Opener", "Setlist", "Performance", "Production", "Crowd"]
        case .festival: ["Lineup", "Best set", "Production", "Crowd", "Site"]
        case .comedy: ["Material", "Delivery", "Crowd", "Venue"]
        case .theatre: ["Cast", "Staging", "Production", "Venue"]
        }
    }
}

/// How someone felt about a night overall. Every night in a band ranks above every night in the bands after it.
enum RankingBand: String, Codable, CaseIterable, Identifiable {
    case loved, fine, didntLove

    var id: String { rawValue }

    var label: String {
        switch self {
        case .loved: "Loved it"
        case .fine: "It was fine"
        case .didntLove: "Didn't love it"
        }
    }

    /// The scores a night in this band can get, best first. A band's best night gets the top score and the rest spread down evenly.
    var scoreRange: ClosedRange<Double> {
        switch self {
        case .loved: 6.8...10
        case .fine: 3.4...6.7
        case .didntLove: 0...3.3
        }
    }

    var order: Int { Self.allCases.firstIndex(of: self) ?? 0 }
}
