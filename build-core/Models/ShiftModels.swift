import Foundation

// Legacy sample data helpers — kept for backwards compatibility.
// All live data is now managed by SharedDataStore / SharedVoiceNote / SharedShiftInfo.
enum SampleData {
    static func durationText(_ duration: TimeInterval) -> String {
        let s = Int(duration)
        if s < 60 { return "\(s)s" }
        return "\(s/60)m \(s%60)s"
    }

    static func timeAgo(_ date: Date) -> String {
        let minutes = Int(-date.timeIntervalSinceNow / 60)
        if minutes < 60 { return "\(minutes)m ago" }
        return "\(minutes / 60)h ago"
    }
}
