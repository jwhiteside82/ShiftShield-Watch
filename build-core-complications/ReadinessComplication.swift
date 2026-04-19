import WidgetKit
import SwiftUI
import ClockKit

// MARK: - Timeline Entry

struct ReadinessEntry: TimelineEntry {
    let date: Date
    let score: Int
    let label: String
    let tintColor: Color

    static func make(score: Int) -> ReadinessEntry {
        ReadinessEntry(
            date: Date(),
            score: score,
            label: scoreLabel(score),
            tintColor: scoreTint(score)
        )
    }

    private static func scoreLabel(_ score: Int) -> String {
        switch score {
        case 85...100: return "Peak"
        case 70..<85:  return "Good"
        case 50..<70:  return "Fair"
        default:       return "Low"
        }
    }

    private static func scoreTint(_ score: Int) -> Color {
        switch score {
        case 85...100: return .green
        case 70..<85:  return Color(red: 0.2, green: 0.7, blue: 1.0)
        case 50..<70:  return .orange
        default:       return .red
        }
    }
}

// MARK: - Timeline Provider

struct ReadinessProvider: TimelineProvider {
    func placeholder(in context: Context) -> ReadinessEntry {
        ReadinessEntry.make(score: 92)
    }

    func getSnapshot(in context: Context, completion: @escaping (ReadinessEntry) -> Void) {
        completion(ReadinessEntry.make(score: loadScore()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ReadinessEntry>) -> Void) {
        let entry = ReadinessEntry.make(score: loadScore())
        let next = Calendar.current.date(byAdding: .minute, value: 15, to: Date()) ?? Date()
        completion(Timeline(entries: [entry], policy: .after(next)))
    }

    private func loadScore() -> Int {
        UserDefaults(suiteName: "group.com.example.buildcore")?.integer(forKey: "readinessScore") ?? 92
    }
}

// MARK: - Complication Views

struct CircularReadinessView: View {
    let entry: ReadinessEntry

    var body: some View {
        ZStack {
            Circle()
                .stroke(entry.tintColor.opacity(0.25), lineWidth: 3)
            Circle()
                .trim(from: 0, to: CGFloat(entry.score) / 100)
                .stroke(entry.tintColor, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text("\(entry.score)")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundColor(entry.tintColor)
        }
    }
}

struct CornerReadinessView: View {
    let entry: ReadinessEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text("\(entry.score)")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(entry.tintColor)
            Text(entry.label)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(.secondary)
        }
    }
}

struct RectangularReadinessView: View {
    let entry: ReadinessEntry

    var progress: Double { Double(entry.score) / 100.0 }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Image(systemName: "shield.fill")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(entry.tintColor)
                Text("READINESS")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(.secondary)
                Spacer()
                Text("\(entry.score)%")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundColor(entry.tintColor)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(entry.tintColor.opacity(0.2))
                        .frame(height: 6)
                    Capsule()
                        .fill(entry.tintColor)
                        .frame(width: geo.size.width * progress, height: 6)
                }
            }
            .frame(height: 6)
            Text(entry.label + " · Updated now")
                .font(.system(size: 9))
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 2)
    }
}

// MARK: - Widget Definition

struct ReadinessWidget: Widget {
    static let kind = "ReadinessComplication"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: Self.kind, provider: ReadinessProvider()) { entry in
            ReadinessWidgetEntryView(entry: entry)
                .containerBackground(.black.opacity(0.001), for: .widget)
        }
        .configurationDisplayName("Readiness Score")
        .description("Your current ShiftShield readiness score at a glance.")
        .supportedFamilies([
            .accessoryCircular,
            .accessoryCorner,
            .accessoryRectangular,
            .accessoryInline
        ])
    }
}

struct ReadinessWidgetEntryView: View {
    @Environment(\.widgetFamily) var family
    let entry: ReadinessEntry

    var body: some View {
        switch family {
        case .accessoryCircular:
            CircularReadinessView(entry: entry)
        case .accessoryCorner:
            CornerReadinessView(entry: entry)
        case .accessoryRectangular:
            RectangularReadinessView(entry: entry)
        case .accessoryInline:
            Label("\(entry.score)% \(entry.label)", systemImage: "shield.fill")
        default:
            CircularReadinessView(entry: entry)
        }
    }
}

// MARK: - Widget Bundle

@main
struct ReadinessWidgetBundle: WidgetBundle {
    var body: some Widget {
        ReadinessWidget()
    }
}
