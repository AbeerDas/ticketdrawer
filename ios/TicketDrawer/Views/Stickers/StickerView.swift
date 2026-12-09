import SwiftUI

/// Draws one sticker for a night at whatever width it's given, keeping its shape.
struct StickerView: View {
    let design: StickerDesign
    let title: String
    let venue: String
    let date: Date
    /// The night's first photo, shown by the photo print design.
    var photoFileName: String?

    var body: some View {
        let size = canvasSize
        Color.clear
            .aspectRatio(design.aspectRatio, contentMode: .fit)
            .overlay {
                GeometryReader { geometry in
                    art
                        .frame(width: size.width, height: size.height)
                        .modifier(DieCutEdge())
                        .scaleEffect(geometry.size.width / size.width)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                }
            }
            .accessibilityLabel("\(title) sticker")
    }

    private var ink: Color { StickerInk.color(for: title) }
    private var name: String { title.uppercased() }
    private var when: String { date.formatted(.dateTime.month(.abbreviated).day().year()).uppercased() }

    /// The size each design is drawn at before it's scaled to fit.
    private var canvasSize: CGSize {
        switch design {
        case .photo: CGSize(width: 120, height: 146)
        case .badge, .sun: CGSize(width: 120, height: 120)
        case .ribbon: CGSize(width: 200, height: 70)
        case .stamp: CGSize(width: 170, height: 92)
        case .ticket: CGSize(width: 180, height: 90)
        case .pick: CGSize(width: 100, height: 110)
        case .wristband: CGSize(width: 210, height: 64)
        case .mic: CGSize(width: 80, height: 130)
        case .haha: CGSize(width: 140, height: 104)
        case .masks: CGSize(width: 150, height: 112)
        }
    }

    @ViewBuilder private var art: some View {
        switch design {
        case .photo:
            VStack(spacing: 6) {
                Group {
                    if let photoFileName, let image = MediaStore.image(named: photoFileName) {
                        Image(uiImage: image).resizable().scaledToFill()
                    } else {
                        Color(hex: 0x2A0D18)
                    }
                }
                .frame(width: 104, height: 104)
                .clipped()
                Text(title.lowercased()).font(.system(size: 11, design: .serif).italic()).foregroundStyle(Color.ink)
                    .lineLimit(1).minimumScaleFactor(0.6).frame(width: 104)
            }
            .padding(.top, 8).padding(.bottom, 10)
            .background(Color(hex: 0xFFFDF8))
            .overlay(alignment: .top) {
                Rectangle().fill(Color(hex: 0xF3B6C6).opacity(0.75)).frame(width: 44, height: 14)
                    .rotationEffect(.degrees(-4)).offset(y: -6)
            }
        case .badge:
            ZStack {
                Circle().fill(ink).padding(4)
                Circle().strokeBorder(.white, style: StrokeStyle(lineWidth: 2, dash: [4, 4])).padding(13)
                VStack(spacing: 4) {
                    Text("★ LIVE ★").font(.system(size: 9, design: .monospaced))
                    Text(name).font(.poster(22)).lineLimit(1).minimumScaleFactor(0.4).frame(width: 84)
                    Text(when).font(.system(size: 8, design: .monospaced))
                }
                .foregroundStyle(.white)
            }
        case .ribbon:
            ZStack {
                RibbonShape().fill(ink).padding(.vertical, 14).padding(.horizontal, 6)
                Text(name).font(.poster(26)).foregroundStyle(.white).lineLimit(1).minimumScaleFactor(0.4).frame(width: 150)
            }
        case .stamp:
            ZStack {
                RoundedRectangle(cornerRadius: 8).fill(Color(hex: 0xFFF8EC)).padding(4)
                RoundedRectangle(cornerRadius: 8).strokeBorder(ink, lineWidth: 4).padding(4)
                RoundedRectangle(cornerRadius: 4).strokeBorder(ink, lineWidth: 1.5).padding(11)
                VStack(spacing: 2) {
                    Text(venue.uppercased()).font(.system(size: 10, design: .monospaced)).lineLimit(1).minimumScaleFactor(0.5).frame(width: 130)
                    Text(when).font(.poster(26)).lineLimit(1).minimumScaleFactor(0.5).frame(width: 140)
                }
                .foregroundStyle(ink)
            }
        case .ticket:
            ZStack(alignment: .leading) {
                TicketShape().fill(Color(hex: 0xF6E7C8)).padding(6)
                Path { path in
                    path.move(to: CGPoint(x: 134, y: 12))
                    path.addLine(to: CGPoint(x: 134, y: 78))
                }
                .stroke(Color(hex: 0xB89B6A), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                VStack(alignment: .leading, spacing: 3) {
                    Text("ADMIT ONE").font(.system(size: 9, design: .monospaced)).foregroundStyle(ink)
                    Text(name).font(.poster(22)).foregroundStyle(Color.ink).lineLimit(1).minimumScaleFactor(0.4)
                    Text(when).font(.system(size: 8, design: .monospaced)).foregroundStyle(Color(hex: 0x6B5A3A))
                }
                .frame(width: 110, alignment: .leading)
                .padding(.leading, 16)
            }
        case .pick:
            ZStack {
                PickShape().fill(ink).padding(4)
                Image(systemName: "bolt.fill").font(.system(size: 44)).foregroundStyle(.white)
            }
        case .wristband:
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 12).fill(ink).padding(.vertical, 12).padding(.horizontal, 4)
                RoundedRectangle(cornerRadius: 5).fill(Color(hex: 0xD9D9DE))
                    .overlay(RoundedRectangle(cornerRadius: 5).stroke(Color(hex: 0x9A9AA8)))
                    .frame(width: 26, height: 48).offset(x: 170)
                Text("ALL ACCESS · \(date.formatted(.dateTime.year()))")
                    .font(.system(size: 10, weight: .medium, design: .monospaced)).foregroundStyle(.white).padding(.leading, 18)
            }
        case .sun:
            ZStack {
                ForEach(0..<12, id: \.self) { ray in
                    Triangle().fill(Color(hex: 0xF2B632)).frame(width: 12, height: 20).offset(y: -46)
                        .rotationEffect(.degrees(Double(ray) * 30))
                }
                Circle().fill(Color(hex: 0xF2B632)).frame(width: 64)
                Circle().fill(Color(hex: 0xF7C95A)).frame(width: 52)
                Text("SUMMER").font(.poster(16)).foregroundStyle(Color(hex: 0x7A4B00))
            }
        case .mic:
            ZStack(alignment: .top) {
                RoundedRectangle(cornerRadius: 7).fill(Color(hex: 0x22242F)).frame(width: 18, height: 70).offset(y: 46)
                Rectangle().fill(ink).frame(width: 18, height: 10).offset(y: 60)
                Circle().fill(Color(hex: 0x6B6F80)).overlay(Circle().stroke(Color(hex: 0x3B3E4A), lineWidth: 2))
                    .overlay(Image(systemName: "circle.grid.3x3.fill").font(.system(size: 26)).foregroundStyle(Color(hex: 0x4A4D5C)))
                    .frame(width: 50, height: 50).offset(y: 5)
            }
        case .haha:
            ZStack {
                SpeechBubbleShape().fill(.white)
                SpeechBubbleShape().stroke(Color.ink, lineWidth: 3)
                Text("HA!").font(.poster(40)).foregroundStyle(ink).offset(y: -10)
            }
        case .masks:
            ZStack {
                MaskFace(fill: Color(hex: 0xF2B632), smiling: true).frame(width: 76, height: 92).rotationEffect(.degrees(-12)).offset(x: -27)
                MaskFace(fill: ink, smiling: false).frame(width: 76, height: 92).rotationEffect(.degrees(12)).offset(x: 27)
            }
        }
    }
}

/// A thin white border and a soft shadow around the drawing's outline, like a die-cut vinyl sticker.
private struct DieCutEdge: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(color: .white, radius: 0, x: 2, y: 0)
            .shadow(color: .white, radius: 0, x: -2, y: 0)
            .shadow(color: .white, radius: 0, x: 0, y: 2)
            .shadow(color: .white, radius: 0, x: 0, y: -2)
            .shadow(color: .black.opacity(0.18), radius: 2, y: 1)
    }
}

nonisolated private struct RibbonShape: Shape {
    func path(in rect: CGRect) -> Path {
        let notch = rect.height / 2.8
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX - notch, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX + notch, y: rect.midY))
        path.closeSubpath()
        return path
    }
}

nonisolated private struct TicketShape: Shape {
    func path(in rect: CGRect) -> Path {
        let bite: CGFloat = 9
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY - bite))
        path.addArc(center: CGPoint(x: rect.maxX, y: rect.midY), radius: bite, startAngle: .degrees(270), endAngle: .degrees(90), clockwise: true)
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.midY + bite))
        path.addArc(center: CGPoint(x: rect.minX, y: rect.midY), radius: bite, startAngle: .degrees(90), endAngle: .degrees(270), clockwise: true)
        path.closeSubpath()
        return path
    }
}

nonisolated private struct PickShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addCurve(
            to: CGPoint(x: rect.midX, y: rect.maxY),
            control1: CGPoint(x: rect.maxX + rect.width * 0.1, y: rect.minY),
            control2: CGPoint(x: rect.maxX - rect.width * 0.1, y: rect.maxY - rect.height * 0.2)
        )
        path.addCurve(
            to: CGPoint(x: rect.midX, y: rect.minY),
            control1: CGPoint(x: rect.minX + rect.width * 0.1, y: rect.maxY - rect.height * 0.2),
            control2: CGPoint(x: rect.minX - rect.width * 0.1, y: rect.minY)
        )
        return path
    }
}

nonisolated private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

nonisolated private struct SpeechBubbleShape: Shape {
    func path(in rect: CGRect) -> Path {
        let body = CGRect(x: rect.minX + 6, y: rect.minY + 10, width: rect.width - 12, height: rect.height * 0.62)
        var path = Path(roundedRect: body, cornerRadius: 8)
        path.move(to: CGPoint(x: body.minX + 28, y: body.maxY))
        path.addLine(to: CGPoint(x: body.minX + 22, y: rect.maxY - 6))
        path.addLine(to: CGPoint(x: body.minX + 46, y: body.maxY))
        return path
    }
}

private struct MaskFace: View {
    let fill: Color
    let smiling: Bool

    var body: some View {
        ZStack {
            Ellipse().fill(fill)
            HStack(spacing: 14) {
                Ellipse().fill(Color.ink).frame(width: 14, height: 10)
                Ellipse().fill(Color.ink).frame(width: 14, height: 10)
            }
            .offset(y: -10)
            Arc(smiling: smiling).stroke(Color.ink, lineWidth: 4).frame(width: 40, height: 14).offset(y: 20)
        }
    }

    nonisolated private struct Arc: Shape {
        let smiling: Bool
        func path(in rect: CGRect) -> Path {
            var path = Path()
            let edge = smiling ? rect.minY : rect.maxY
            let bend = smiling ? rect.maxY + rect.height : rect.minY - rect.height
            path.move(to: CGPoint(x: rect.minX, y: edge))
            path.addQuadCurve(to: CGPoint(x: rect.maxX, y: edge), control: CGPoint(x: rect.midX, y: bend))
            return path
        }
    }
}

#Preview {
    ScrollView {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 140))]) {
            ForEach(StickerDesign.allCases) { design in
                StickerView(design: design, title: "Velvet Static", venue: "Brooklyn Steel", date: .now).padding()
            }
        }
    }
    .background(Color.paper)
}
