import Foundation
import SwiftData
import SwiftUI
import UIKit

/// Made-up nights and a laid-out scrapbook, added on first launch so every screen has something to show.
/// Every performer and venue here is invented, the same set the clickable prototype uses.
enum SampleData {
    static func seedIfEmpty(_ context: ModelContext) {
        let existing = (try? context.fetchCount(FetchDescriptor<Night>())) ?? 0
        guard existing == 0 else { return }

        let nights: [(Night, StickerDesign, Double, Double, Double, Double)] = [
            (night(.concert, "Velvet Static", "Brooklyn Steel", "Brooklyn", "2026-11-14", .loved, 0,
                   ["Opener": 3, "Setlist": 5, "Performance": 5, "Production": 4, "Crowd": 5],
                   "Played the whole second album. Floor was shaking by the encore."), .photo, 0.27, 0.17, 0.32, -8),
            (night(.concert, "Kite Parade", "The Fillmore", "San Francisco", "2026-10-25", .loved, 1,
                   ["Opener": 4, "Setlist": 4, "Performance": 5, "Production": 3, "Crowd": 4]), .ribbon, 0.68, 0.11, 0.5, 6),
            (night(.theatre, "The Glass Orchard", "Lyric Theatre", "New York", "2026-09-20", .fine, 0,
                   ["Cast": 4, "Staging": 3, "Production": 3, "Venue": 4]), .masks, 0.73, 0.37, 0.36, 10),
            (night(.comedy, "Mara Quinn", "The Basement Room", "New York", "2026-08-29", .loved, 0,
                   ["Material": 5, "Delivery": 5, "Crowd": 4, "Venue": 3]), .haha, 0.27, 0.4, 0.34, -6),
            (night(.festival, "Lowtide Festival, Day 2", "Pier 9", "Boston", "2026-07-18", .fine, 0,
                   ["Lineup": 4, "Best set": 5, "Production": 3, "Crowd": 2, "Site": 2],
                   "Morrow's set was the best thing all weekend. Lines were brutal."), .photo, 0.5, 0.6, 0.3, 7),
            (night(.concert, "Morrow", "Union Transfer", "Philadelphia", "2026-06-20", .loved, 2,
                   ["Opener": 2, "Setlist": 4, "Performance": 4, "Production": 4, "Crowd": 3]), .ticket, 0.3, 0.81, 0.46, 4),
            (night(.concert, "The Lantern Choir", "Bowery Ballroom", "New York", "2026-06-06", .fine, 3,
                   ["Opener": 3, "Setlist": 3, "Performance": 4, "Production": 2, "Crowd": 3]), .stamp, 0.74, 0.86, 0.42, -5),
            (night(.concert, "Night Bus", "Mercury Lounge", "New York", "2026-04-11", .didntLove, 4,
                   ["Opener": 4, "Setlist": 2, "Performance": 2, "Production": 2, "Crowd": 2],
                   "Opener was better than the headliner."), .pick, 0.84, 0.66, 0.19, 14),
        ]
        for (layer, entry) in nights.enumerated() {
            let (night, design, x, y, scale, rotation) = entry
            night.photoFileNames = (0..<photoCounts[layer]).compactMap { _ in try? MediaStore.savePhoto(stageLights(for: night.kind)) }
            context.insert(night)
            context.insert(ScrapbookSticker(
                nightID: night.id, design: design, x: x, y: y, scale: scale, rotationDegrees: rotation, layer: layer + 1
            ))
        }
        try? context.save()
    }

    /// How many made-up photos each sample night gets, in the order the nights are listed.
    private static let photoCounts = [5, 3, 0, 2, 6, 3, 1, 0]

    /// A made-up concert photo, blurred stage lights in the kind's colours over a dark crowd.
    private static func stageLights(for kind: EventKind) -> UIImage {
        let size = CGSize(width: 900, height: 1200)
        let palette: [UIColor] = [UIColor(kind.posterColors[0]), .systemPink, .systemOrange, .systemTeal, .white]
        return UIGraphicsImageRenderer(size: size).image { renderer in
            let context = renderer.cgContext
            UIColor(kind.posterColors[1]).setFill()
            context.fill(CGRect(origin: .zero, size: size))
            for _ in 0..<16 {
                let color = palette.randomElement() ?? .white
                let centre = CGPoint(x: .random(in: 0...size.width), y: .random(in: 0...size.height * 0.7))
                let radius = CGFloat.random(in: 60...260)
                let colors = [color.withAlphaComponent(0.7).cgColor, color.withAlphaComponent(0).cgColor] as CFArray
                if let gradient = CGGradient(colorsSpace: nil, colors: colors, locations: [0, 1]) {
                    context.drawRadialGradient(gradient, startCenter: centre, startRadius: 0, endCenter: centre, endRadius: radius, options: [])
                }
            }
            UIColor.black.setFill()
            for _ in 0..<26 {
                let head = CGFloat.random(in: 50...90)
                let x = CGFloat.random(in: -40...size.width)
                let y = size.height - CGFloat.random(in: 120...240)
                context.fillEllipse(in: CGRect(x: x, y: y, width: head, height: head * 1.15))
                context.fill(CGRect(x: x - head * 0.4, y: y + head * 0.8, width: head * 1.8, height: size.height))
            }
        }
    }

    private static func night(
        _ kind: EventKind, _ title: String, _ venue: String, _ city: String, _ day: String, _ band: RankingBand,
        _ rank: Int, _ parts: [String: Int], _ note: String = ""
    ) -> Night {
        let date = (try? Date("\(day)T20:00:00Z", strategy: .iso8601)) ?? .now
        return Night(kind: kind, title: title, venue: venue, city: city, date: date, band: band, partScores: parts, note: note, rankPosition: rank)
    }
}
