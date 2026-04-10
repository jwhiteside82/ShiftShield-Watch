import Foundation

struct VoiceNote: Identifiable {
    let id = UUID()
    let title: String
    let duration: TimeInterval
    let date: Date
    let isUrgent: Bool
}

struct ShiftInfo {
    let isActive: Bool
    let location: String
    let startTime: Date
    let elapsedHours: Double
    let safetyScore: Int
}

enum SampleData {
    static let currentShift = ShiftInfo(
        isActive: true,
        location: "Downtown Office",
        startTime: Calendar.current.date(byAdding: .hour, value: -4, to: Date()) ?? Date(),
        elapsedHours: 4.2,
        safetyScore: 92
    )

    static let recentNotes: [VoiceNote] = [
        VoiceNote(title: "Spill in hallway B", duration: 12, date: Date().addingTimeInterval(-1800), isUrgent: true),
        VoiceNote(title: "Equipment check done", duration: 8, date: Date().addingTimeInterval(-5400), isUrgent: false),
        VoiceNote(title: "Shift handoff notes", duration: 23, date: Date().addingTimeInterval(-10800), isUrgent: false),
    ]

    static func durationText(_ duration: TimeInterval) -> String {
        let seconds = Int(duration)
        return "\(seconds)s"
    }

    static func timeAgo(_ date: Date) -> String {
        let minutes = Int(-date.timeIntervalSinceNow / 60)
        if minutes < 60 { return "\(minutes)m ago" }
        return "\(minutes / 60)h ago"
    }
}
