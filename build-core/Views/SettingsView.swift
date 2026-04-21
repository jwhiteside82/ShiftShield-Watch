import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var store: SharedDataStore

    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                connectionCard
                appInfoCard
            }
            .padding(.horizontal, 4)
        }
        .navigationTitle("Settings")
    }

    private var connectionCard: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: "iphone")
                    .font(.system(size: 20))
                    .foregroundStyle(store.isPhoneReachable ? AppColors.safe : AppColors.secondaryText)
                VStack(alignment: .leading, spacing: 2) {
                    Text("iPhone App")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.white)
                    Text(store.isPhoneReachable ? "Connected" : "Not reachable")
                        .font(.system(size: 10))
                        .foregroundStyle(store.isPhoneReachable ? AppColors.safe : AppColors.secondaryText)
                }
                Spacer()
                Circle()
                    .fill(store.isPhoneReachable ? AppColors.safe : AppColors.secondaryText)
                    .frame(width: 8, height: 8)
            }
            if let last = store.lastSync {
                HStack {
                    Text("Last sync:")
                        .font(.system(size: 9))
                        .foregroundStyle(AppColors.secondaryText)
                    Text(last, style: .relative)
                        .font(.system(size: 9))
                        .foregroundStyle(AppColors.secondaryText)
                    Spacer()
                }
            }
        }
        .padding(10)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var appInfoCard: some View {
        VStack(spacing: 6) {
            HStack {
                Text("Bundle ID")
                    .font(.system(size: 10))
                    .foregroundStyle(AppColors.secondaryText)
                Spacer()
                Text("shiftshield")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundStyle(AppColors.primary)
            }
            HStack {
                Text("App Group")
                    .font(.system(size: 10))
                    .foregroundStyle(AppColors.secondaryText)
                Spacer()
                Text("✓ Shared")
                    .font(.system(size: 10))
                    .foregroundStyle(AppColors.safe)
            }
            HStack {
                Text("Version")
                    .font(.system(size: 10))
                    .foregroundStyle(AppColors.secondaryText)
                Spacer()
                Text("1.0")
                    .font(.system(size: 10))
                    .foregroundStyle(.white)
            }
        }
        .padding(10)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
