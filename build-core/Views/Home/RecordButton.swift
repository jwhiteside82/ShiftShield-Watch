import SwiftUI

struct RecordButton: View {
    @Binding var isRecording: Bool
    let store: SharedDataStore
    @State private var recordingSeconds = 0
    @State private var timer: Timer? = nil

    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.3)) {
                isRecording.toggle()
            }
            if isRecording {
                startTimer()
            } else {
                stopAndSave()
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
            Text(isRecording ? timerLabel : "Voice Note")
                .font(.system(size: 14, weight: .bold))
        }
        .foregroundStyle(.white)
    }

    private var timerLabel: String {
        String(format: "%d:%02d", recordingSeconds / 60, recordingSeconds % 60)
    }

    private func startTimer() {
        recordingSeconds = 0
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            recordingSeconds += 1
        }
    }

    private func stopAndSave() {
        timer?.invalidate()
        timer = nil
        guard recordingSeconds > 1 else { return }
        let note = SharedVoiceNote(
            title: "Voice note \(shortTime())",
            duration: TimeInterval(recordingSeconds),
            date: Date(),
            isUrgent: false
        )
        store.saveNote(note)
        recordingSeconds = 0
    }

    private func shortTime() -> String {
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        return f.string(from: Date())
    }
}
