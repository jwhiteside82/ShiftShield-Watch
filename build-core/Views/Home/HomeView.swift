import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: SharedDataStore
    @State private var isRecording = false

    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                ShiftStatusHeader(shift: store.shift)
                syncBadge
                RecordButton(isRecording: $isRecording, store: store)
                SafetyScoreCard(score: store.shift.safetyScore)
                RecentNotesSection(notes: store.voiceNotes)
            }
            .padding(.horizontal, 2)
        }
        .navigationTitle("ShiftShield")
    }

    @ViewBuilder
    private var syncBadge: some View {
        if let last = store.lastSync {
            HStack(spacing: 4) {
                Circle()
                    .fill(store.isPhoneReachable ? AppColors.safe : AppColors.secondaryText)
                    .frame(width: 5, height: 5)
                Text(store.isPhoneReachable ? "iPhone Connected" : "Last sync \(relativeTime(last))")
                    .font(.system(size: 9))
                    .foregroundStyle(AppColors.secondaryText)
            }
            .padding(.vertical, 2)
        }
    }

    private func relativeTime(_ date: Date) -> String {
        let mins = Int(-date.timeIntervalSinceNow / 60)
        if mins < 60 { return "\(mins)m ago" }
        return "\(mins / 60)h ago"
    }
}

#Preview {
    HomeView().environmentObject(SharedDataStore.shared)
}
