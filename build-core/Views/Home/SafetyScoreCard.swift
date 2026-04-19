import SwiftUI
import WidgetKit

struct SafetyScoreCard: View {
    let score: Int

    private var scoreColor: Color {
        if score >= 80 { return AppColors.safe }
        if score >= 50 { return AppColors.alert }
        return AppColors.danger
    }

    var body: some View {
        HStack {
            let _ = Self.publishScore(score)
            VStack(alignment: .leading, spacing: 2) {
                Text("Safety Score")
                    .font(.system(size: 10))
                    .foregroundStyle(AppColors.secondaryText)
                Text("\(score)%")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(scoreColor)
            }
            Spacer()
            scoreRing
        }
        .padding(10)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var scoreRing: some View {
        ZStack {
            Circle()
                .stroke(scoreColor.opacity(0.2), lineWidth: 4)
            Circle()
                .trim(from: 0, to: CGFloat(score) / 100)
                .stroke(scoreColor, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Image(systemName: "shield.checkered")
                .font(.system(size: 12))
                .foregroundStyle(scoreColor)
        }
        .frame(width: 36, height: 36)
    }

    @discardableResult
    static func publishScore(_ score: Int) -> Bool {
        let defaults = UserDefaults(suiteName: "group.com.example.buildcore")
        defaults?.set(score, forKey: "readinessScore")
        defaults?.synchronize()
        WidgetCenter.shared.reloadAllTimelines()
        return true
    }
}
