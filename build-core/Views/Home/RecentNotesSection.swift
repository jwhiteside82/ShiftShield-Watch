import SwiftUI

struct RecentNotesSection: View {
    let notes: [SharedVoiceNote]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            sectionHeader
            if notes.isEmpty {
                emptyState
            } else {
                ForEach(notes.prefix(5)) { note in
                    NoteRow(note: note)
                }
            }
        }
    }

    private var sectionHeader: some View {
        Text("Recent Notes")
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(AppColors.secondaryText)
            .padding(.leading, 4)
    }

    private var emptyState: some View {
        Text("No notes yet — tap Record to start")
            .font(.system(size: 10))
            .foregroundStyle(AppColors.secondaryText)
            .multilineTextAlignment(.center)
            .padding(.vertical, 8)
    }
}

struct NoteRow: View {
    let note: SharedVoiceNote

    var body: some View {
        HStack(spacing: 8) {
            noteIcon
            noteInfo
            Spacer()
            durationLabel
        }
        .padding(8)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    private var noteIcon: some View {
        Image(systemName: note.isUrgent ? "exclamationmark.circle.fill" : "waveform")
            .font(.system(size: 12))
            .foregroundStyle(note.isUrgent ? AppColors.danger : AppColors.primary)
    }

    private var noteInfo: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(note.title)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(.white)
                .lineLimit(1)
            Text(timeAgo(note.date))
                .font(.system(size: 9))
                .foregroundStyle(AppColors.secondaryText)
        }
    }

    private var durationLabel: some View {
        Text(durationText(note.duration))
            .font(.system(size: 10, weight: .medium, design: .monospaced))
            .foregroundStyle(AppColors.secondaryText)
    }

    private func timeAgo(_ date: Date) -> String {
        let minutes = Int(-date.timeIntervalSinceNow / 60)
        if minutes < 60 { return "\(minutes)m ago" }
        return "\(minutes / 60)h ago"
    }

    private func durationText(_ duration: TimeInterval) -> String {
        let s = Int(duration)
        if s < 60 { return "\(s)s" }
        return "\(s/60)m \(s%60)s"
    }
}
