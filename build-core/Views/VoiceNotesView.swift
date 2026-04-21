import SwiftUI

struct VoiceNotesView: View {
    @EnvironmentObject var store: SharedDataStore

    var body: some View {
        NavigationStack {
            Group {
                if store.voiceNotes.isEmpty {
                    emptyState
                } else {
                    notesList
                }
            }
            .navigationTitle("Notes")
        }
    }

    private var notesList: some View {
        List(store.voiceNotes) { note in
            NoteRow(note: note)
                .listRowBackground(AppColors.cardBackground)
                .listRowInsets(EdgeInsets(top: 4, leading: 4, bottom: 4, trailing: 4))
        }
        .listStyle(.carousel)
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "mic.circle.fill")
                .font(.system(size: 36))
                .foregroundStyle(AppColors.primary)
            Text("No voice notes yet")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.white)
            Text("Record a note from\nthe Home screen")
                .font(.system(size: 11))
                .foregroundStyle(AppColors.secondaryText)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
