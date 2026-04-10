import SwiftUI

struct HomeView: View {
    private let shift = SampleData.currentShift
    @State private var isRecording = false

    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                ShiftStatusHeader(shift: shift)
                RecordButton(isRecording: $isRecording)
                SafetyScoreCard(score: shift.safetyScore)
                RecentNotesSection()
            }
            .padding(.horizontal, 2)
        }
        .navigationTitle("ShiftShield")
    }
}

#Preview {
    HomeView()
}
