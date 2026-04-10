import SwiftUI

struct VoiceNotesView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "mic.circle.fill")
                .font(.system(size: 36))
                .foregroundStyle(AppColors.primary)
            Text("Voice Notes")
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(.white)
            Text("All your shift recordings\nwill appear here.")
                .font(.system(size: 11))
                .foregroundStyle(AppColors.secondaryText)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
