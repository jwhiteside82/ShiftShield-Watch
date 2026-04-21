import SwiftUI

struct ShiftStatusHeader: View {
    let shift: SharedShiftInfo

    var body: some View {
        VStack(spacing: 4) {
            statusBadge
            locationText
            elapsedText
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .padding(.horizontal, 6)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var statusBadge: some View {
        HStack(spacing: 5) {
            Circle()
                .fill(shift.isActive ? AppColors.safe : AppColors.danger)
                .frame(width: 7, height: 7)
            Text(shift.isActive ? "ON SHIFT" : "OFF SHIFT")
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(shift.isActive ? AppColors.safe : AppColors.danger)
        }
    }

    private var locationText: some View {
        Text(shift.location)
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(.white)
    }

    private var elapsedText: some View {
        Group {
            if shift.isActive {
                Text(String(format: "%.1fh elapsed", shift.elapsedHours))
            } else {
                Text("Tap iPhone app to start shift")
            }
        }
        .font(.system(size: 11))
        .foregroundStyle(AppColors.secondaryText)
    }
}
