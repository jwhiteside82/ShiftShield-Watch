import SwiftUI

struct SafetyView: View {
    @EnvironmentObject var store: SharedDataStore
    @State private var alertSent = false

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                headerSection
                safetyScoreRow
                alertButton
                checkInButton
            }
            .padding(.horizontal, 4)
        }
        .navigationTitle("Safety")
    }

    private var headerSection: some View {
        HStack(spacing: 8) {
            Image(systemName: "shield.lefthalf.filled")
                .font(.system(size: 24))
                .foregroundStyle(AppColors.safe)
            VStack(alignment: .leading, spacing: 2) {
                Text("Safety Tools")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.white)
                Text(store.shift.isActive ? "Shift active" : "No active shift")
                    .font(.system(size: 10))
                    .foregroundStyle(AppColors.secondaryText)
            }
            Spacer()
        }
        .padding(10)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var safetyScoreRow: some View {
        HStack {
            Text("Score")
                .font(.system(size: 12))
                .foregroundStyle(AppColors.secondaryText)
            Spacer()
            Text(store.shift.safetyScore > 0 ? "\(store.shift.safetyScore)%" : "—")
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(scoreColor)
        }
        .padding(10)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var scoreColor: Color {
        let s = store.shift.safetyScore
        if s >= 80 { return AppColors.safe }
        if s >= 50 { return AppColors.alert }
        return AppColors.danger
    }

    private var alertButton: some View {
        Button {
            sendAlert()
        } label: {
            HStack(spacing: 6) {
                Image(systemName: alertSent ? "checkmark.circle.fill" : "bell.badge.fill")
                    .font(.system(size: 14))
                Text(alertSent ? "Alert Sent!" : "Send Alert")
                    .font(.system(size: 13, weight: .bold))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(alertSent ? AppColors.safe : AppColors.danger)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    private var checkInButton: some View {
        Button {
            store.updateSafetyScore(min(100, store.shift.safetyScore + 5))
        } label: {
            HStack(spacing: 6) {
                Image(systemName: "hand.thumbsup.fill")
                    .font(.system(size: 14))
                Text("I'm OK")
                    .font(.system(size: 13, weight: .bold))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(AppColors.primaryGradient)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    private func sendAlert() {
        withAnimation { alertSent = true }
        // Save an urgent note so iPhone app sees it
        let note = SharedVoiceNote(title: "🚨 Safety alert triggered",
                                   duration: 0, date: Date(), isUrgent: true)
        store.saveNote(note)
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            withAnimation { alertSent = false }
        }
    }
}
