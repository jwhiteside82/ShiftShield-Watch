import SwiftUI

struct RecentNotesSection: View {
    private let notes = SampleData.recentNotes

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            sectionHeader
            ForEach(notes) { note in
                NoteRow(note: note)
            }
        }
    }

    private var sectionHeader: some View {
        Text("Recent Notes")
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(AppColors.secondaryText)
            .padding(.leading, 4)
    }
}

struct NoteRow: View {
    let note: VoiceNote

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
            Text(SampleData.timeAgo(note.date))
                .font(.system(size: 9))
                .foregroundStyle(AppColors.secondaryText)
        }
    }

    private var durationLabel: some View {
        Text(SampleData.durationText(note.duration))
            .font(.system(size: 10, weight: .medium, design: .monospaced))
            .foregroundStyle(AppColors.secondaryText)
    }
}
