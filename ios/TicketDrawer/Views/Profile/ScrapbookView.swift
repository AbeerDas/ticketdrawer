import SwiftData
import SwiftUI

/// The profile's one scrapbook page. Tapping a sticker opens its night. In arrange mode a sticker
/// is dragged to move it, pinched to resize it and twisted to turn it, and can be swapped for
/// another from its night's set.
struct ScrapbookView: View {
    let isArranging: Bool
    @Binding var selectedStickerID: UUID?
    @Query(sort: \ScrapbookSticker.layer) private var stickers: [ScrapbookSticker]
    @Query private var nights: [Night]

    var body: some View {
        VStack(spacing: 12) {
            GeometryReader { geometry in
                ZStack {
                    ForEach(stickers) { sticker in
                        if let night = nights.first(where: { $0.id == sticker.nightID }) {
                            PlacedSticker(
                                sticker: sticker, night: night, pageSize: geometry.size, isArranging: isArranging,
                                isSelected: sticker.id == selectedStickerID
                            ) {
                                selectedStickerID = sticker.id
                                sticker.layer = (stickers.map(\.layer).max() ?? 0) + 1
                            }
                        }
                    }
                }
                .frame(width: geometry.size.width, height: geometry.size.height)
                .contentShape(Rectangle())
                .onTapGesture { selectedStickerID = nil }
            }
            .aspectRatio(Scrapbook.pageAspectRatio, contentMode: .fit)
            .background { ScrapbookPaper() }
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .shadow(color: .black.opacity(0.12), radius: 6, y: 2)

            if isArranging, let sticker = stickers.first(where: { $0.id == selectedStickerID }),
               let night = nights.first(where: { $0.id == sticker.nightID }) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Swap the \(night.title) sticker").font(.subheadline.weight(.semibold))
                    StickerPicker(night: night, selected: sticker.design) { sticker.design = $0 }
                }
            } else if isArranging {
                Text("Tap a sticker to move, resize, turn or swap it.").font(.footnote).foregroundStyle(.secondary)
            }
        }
    }
}

private struct PlacedSticker: View {
    @Bindable var sticker: ScrapbookSticker
    let night: Night
    let pageSize: CGSize
    let isArranging: Bool
    let isSelected: Bool
    let onSelect: () -> Void

    @State private var dragOffset = CGSize.zero
    @State private var pinch = 1.0
    @State private var twist = Angle.zero

    var body: some View {
        let width = pageSize.width * min(max(sticker.scale * pinch, Scrapbook.scaleRange.lowerBound), Scrapbook.scaleRange.upperBound)
        let sticker = StickerView(
            design: self.sticker.design, title: night.title, venue: night.venue, date: night.date,
            photoFileName: night.photoFileNames.first
        )
            .frame(width: width)
            .overlay {
                if isSelected {
                    RoundedRectangle(cornerRadius: 6).strokeBorder(Color.ink, style: StrokeStyle(lineWidth: 1.5, dash: [5, 4]))
                        .padding(-6)
                }
            }
            .rotationEffect(.degrees(self.sticker.rotationDegrees) + twist)
            .position(
                x: self.sticker.x * pageSize.width + dragOffset.width,
                y: self.sticker.y * pageSize.height + dragOffset.height
            )

        if isArranging {
            sticker
                .onTapGesture(perform: onSelect)
                .gesture(isSelected ? arrangeGesture : nil)
        } else {
            NavigationLink(value: night.id) { sticker }.buttonStyle(.plain)
        }
    }

    private var arrangeGesture: some Gesture {
        let drag = DragGesture()
            .onChanged { dragOffset = $0.translation }
            .onEnded { value in
                sticker.x = clamp(sticker.x + value.translation.width / pageSize.width, 0.05...0.95)
                sticker.y = clamp(sticker.y + value.translation.height / pageSize.height, 0.05...0.95)
                dragOffset = .zero
            }
        let magnify = MagnifyGesture()
            .onChanged { pinch = $0.magnification }
            .onEnded { value in
                sticker.scale = clamp(sticker.scale * value.magnification, Scrapbook.scaleRange)
                pinch = 1
            }
        let rotate = RotateGesture()
            .onChanged { twist = $0.rotation }
            .onEnded { value in
                sticker.rotationDegrees += value.rotation.degrees
                twist = .zero
            }
        return drag.simultaneously(with: magnify.simultaneously(with: rotate))
    }

    private func clamp(_ value: Double, _ range: ClosedRange<Double>) -> Double {
        min(max(value, range.lowerBound), range.upperBound)
    }
}

/// The scrapbook page as a still picture, for sharing.
struct ScrapbookSnapshot: View {
    let stickers: [ScrapbookSticker]
    let nights: [Night]
    let width: CGFloat

    var body: some View {
        let size = CGSize(width: width, height: width / Scrapbook.pageAspectRatio)
        ZStack {
            ScrapbookPaper()
            ForEach(stickers.sorted { $0.layer < $1.layer }) { sticker in
                if let night = nights.first(where: { $0.id == sticker.nightID }) {
                    StickerView(
                        design: sticker.design, title: night.title, venue: night.venue, date: night.date,
                        photoFileName: night.photoFileNames.first
                    )
                    .frame(width: size.width * sticker.scale)
                    .rotationEffect(.degrees(sticker.rotationDegrees))
                    .position(x: sticker.x * size.width, y: sticker.y * size.height)
                }
            }
        }
        .frame(width: size.width, height: size.height)
    }

    /// The page drawn at three times its width in points, sharp enough for a phone screen or a story.
    func render() -> UIImage? {
        let renderer = ImageRenderer(content: self)
        renderer.scale = 3
        return renderer.uiImage
    }
}

/// A journal page under the stickers. Cream paper with a faint dot grid, a gingham patch in one
/// corner and a torn strip of brown kraft paper along the bottom.
struct ScrapbookPaper: View {
    var body: some View {
        GeometryReader { geometry in
            let size = geometry.size
            ZStack(alignment: .topLeading) {
                Color(hex: 0xFBF8F1)
                Canvas { context, canvasSize in
                    let gap: CGFloat = 14
                    for x in stride(from: gap, to: canvasSize.width, by: gap) {
                        for y in stride(from: gap, to: canvasSize.height, by: gap) {
                            context.fill(Path(ellipseIn: CGRect(x: x, y: y, width: 1.6, height: 1.6)), with: .color(.black.opacity(0.07)))
                        }
                    }
                }
                Gingham()
                    .frame(width: size.width * 0.46, height: size.height * 0.2)
                    .rotationEffect(.degrees(-5))
                    .offset(x: size.width * 0.6, y: -size.height * 0.03)
                TornEdge()
                    .fill(Color(hex: 0xCFAA80))
                    .frame(width: size.width * 0.78, height: size.height * 0.4)
                    .rotationEffect(.degrees(3))
                    .offset(x: -size.width * 0.06, y: size.height * 0.66)
                Rectangle()
                    .fill(Color(hex: 0xA8D8C8).opacity(0.7))
                    .frame(width: size.width * 0.24, height: 16)
                    .rotationEffect(.degrees(-28))
                    .offset(x: size.width * 0.58, y: size.height * 0.64)
            }
        }
        .clipped()
        .accessibilityHidden(true)
    }
}

private struct Gingham: View {
    var body: some View {
        Canvas { context, size in
            context.fill(Path(CGRect(origin: .zero, size: size)), with: .color(Color(hex: 0xFBE3EA)))
            let check: CGFloat = 10
            for x in stride(from: 0, to: size.width, by: check * 2) {
                context.fill(Path(CGRect(x: x, y: 0, width: check, height: size.height)), with: .color(Color(hex: 0xF3A9BE).opacity(0.45)))
            }
            for y in stride(from: 0, to: size.height, by: check * 2) {
                context.fill(Path(CGRect(x: 0, y: y, width: size.width, height: check)), with: .color(Color(hex: 0xF3A9BE).opacity(0.45)))
            }
        }
    }
}

/// A sheet whose top edge is ragged, like paper torn by hand. The tear is the same every time.
private struct TornEdge: Shape {
    nonisolated func path(in rect: CGRect) -> Path {
        var path = Path()
        let teeth = 28
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        for tooth in 0...teeth {
            let x = rect.minX + rect.width * CGFloat(tooth) / CGFloat(teeth)
            let jag = sin(Double(tooth) * 2.3) * 4 + sin(Double(tooth) * 5.1) * 2.5
            path.addLine(to: CGPoint(x: x, y: rect.minY + 8 + jag))
        }
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
