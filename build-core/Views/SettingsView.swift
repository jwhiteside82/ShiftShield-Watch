import SwiftUI

struct SettingsView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "gearshape.fill")
                .font(.system(size: 36))
                .foregroundStyle(AppColors.secondaryText)
            Text("Settings")
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(.white)
            Text("App preferences and\naccount settings.")
                .font(.system(size: 11))
                .foregroundStyle(AppColors.secondaryText)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
