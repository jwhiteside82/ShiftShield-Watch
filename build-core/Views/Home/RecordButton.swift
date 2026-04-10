import SwiftUI

struct RecordButton: View {
    @Binding var isRecording: Bool

    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.3)) {
                isRecording.toggle()
            }
        } label: {
            buttonContent
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(isRecording ? AppColors.voiceGradient : AppColors.primaryGradient)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var buttonContent: some View {
        HStack(spacing: 6) {
            Image(systemName: isRecording ? "stop.fill" : "mic.fill")
                .font(.system(size: 16, weight: .bold))
                .symbolEffect(.pulse, isActive: isRecording)
            Text(isRecording ? "Stop" : "Voice Note")
                .font(.system(size: 14, weight: .bold))
        }
        .foregroundStyle(.white)
    }
}
