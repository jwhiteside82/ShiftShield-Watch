import SwiftUI

struct SafetyView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "shield.lefthalf.filled")
                .font(.system(size: 36))
                .foregroundStyle(AppColors.safe)
            Text("Safety Tools")
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(.white)
            Text("Quick safety alerts and\ncheck-in tools coming soon.")
                .font(.system(size: 11))
                .foregroundStyle(AppColors.secondaryText)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
