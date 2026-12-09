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
            .background(Color.paper)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(Color(.separator)))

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
        let sticker = StickerView(design: self.sticker.design, title: night.title, venue: night.venue, date: night.date)
            .frame(width: width)
            .shadow(color: .black.opacity(0.18), radius: 2, y: 1)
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
