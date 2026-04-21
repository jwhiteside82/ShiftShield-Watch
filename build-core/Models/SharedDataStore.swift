import Foundation
import Combine
import WatchConnectivity

// MARK: - Shared Keys (must match iPhone app)
enum SharedKeys {
    static let appGroup      = "group.com.example.shiftshield"
    static let isOnShift     = "isOnShift"
    static let shiftStart    = "shiftStart"
    static let shiftLocation = "shiftLocation"
    static let safetyScore   = "safetyScore"
    static let voiceNotes    = "voiceNotes"
    static let lastSync      = "lastSync"
}

// MARK: - Shared Voice Note (Codable for App Group & WC transfer)
struct SharedVoiceNote: Identifiable, Codable, Equatable {
    var id: UUID
    var title: String
    var duration: TimeInterval
    var date: Date
    var isUrgent: Bool

    init(id: UUID = UUID(), title: String, duration: TimeInterval,
         date: Date = Date(), isUrgent: Bool = false) {
        self.id       = id
        self.title    = title
        self.duration = duration
        self.date     = date
        self.isUrgent = isUrgent
    }
}

// MARK: - Shared Shift Info
struct SharedShiftInfo: Codable {
    var isActive: Bool
    var location: String
    var startTime: Date
    var safetyScore: Int

    var elapsedHours: Double {
        guard isActive else { return 0 }
        return Date().timeIntervalSince(startTime) / 3600
    }

    static let placeholder = SharedShiftInfo(
        isActive: false,
        location: "Not on shift",
        startTime: Date(),
        safetyScore: 0
    )
}

// MARK: - Data Store
@MainActor
final class SharedDataStore: NSObject, ObservableObject {
    static let shared = SharedDataStore()

    @Published var shift: SharedShiftInfo = .placeholder
    @Published var voiceNotes: [SharedVoiceNote] = []
    @Published var isPhoneReachable = false
    @Published var lastSync: Date? = nil

    private let defaults = UserDefaults(suiteName: SharedKeys.appGroup)

    override private init() {
        super.init()
        loadFromDefaults()
        setupWatchConnectivity()
    }

    // MARK: - Persistence
    func loadFromDefaults() {
        let isActive  = defaults?.bool(forKey: SharedKeys.isOnShift) ?? false
        let location  = defaults?.string(forKey: SharedKeys.shiftLocation) ?? "Not on shift"
        let start     = defaults?.object(forKey: SharedKeys.shiftStart) as? Date ?? Date()
        let score     = defaults?.integer(forKey: SharedKeys.safetyScore) ?? 0
        shift = SharedShiftInfo(isActive: isActive, location: location,
                                startTime: start, safetyScore: score)

        if let data = defaults?.data(forKey: SharedKeys.voiceNotes),
           let decoded = try? JSONDecoder().decode([SharedVoiceNote].self, from: data) {
            voiceNotes = decoded
        } else {
            voiceNotes = SampleData.seedNotes
        }
        lastSync = defaults?.object(forKey: SharedKeys.lastSync) as? Date
    }

    func saveNote(_ note: SharedVoiceNote) {
        voiceNotes.insert(note, at: 0)
        persistNotes()
        sendNoteToPhone(note)
    }

    private func persistNotes() {
        if let data = try? JSONEncoder().encode(voiceNotes) {
            defaults?.set(data, forKey: SharedKeys.voiceNotes)
        }
        defaults?.set(shift.safetyScore, forKey: SharedKeys.safetyScore)
        defaults?.synchronize()
    }

    func updateSafetyScore(_ score: Int) {
        shift.safetyScore = score
        defaults?.set(score, forKey: SharedKeys.safetyScore)
        defaults?.synchronize()
    }

    // MARK: - WatchConnectivity
    private func setupWatchConnectivity() {
        guard WCSession.isSupported() else { return }
        let session = WCSession.default
        session.delegate = self
        session.activate()
    }

    private func sendNoteToPhone(_ note: SharedVoiceNote) {
        guard WCSession.default.isReachable,
              let data = try? JSONEncoder().encode(note) else { return }
        WCSession.default.sendMessage(["newNote": data], replyHandler: nil)
    }

    private func applyContext(_ context: [String: Any]) {
        if let isActive = context[SharedKeys.isOnShift] as? Bool {
            shift.isActive = isActive
            defaults?.set(isActive, forKey: SharedKeys.isOnShift)
        }
        if let location = context[SharedKeys.shiftLocation] as? String {
            shift.location = location
            defaults?.set(location, forKey: SharedKeys.shiftLocation)
        }
        if let ts = context[SharedKeys.shiftStart] as? TimeInterval {
            shift.startTime = Date(timeIntervalSince1970: ts)
            defaults?.set(shift.startTime, forKey: SharedKeys.shiftStart)
        }
        if let score = context[SharedKeys.safetyScore] as? Int {
            shift.safetyScore = score
            defaults?.set(score, forKey: SharedKeys.safetyScore)
        }
        if let notesData = context[SharedKeys.voiceNotes] as? Data,
           let notes = try? JSONDecoder().decode([SharedVoiceNote].self, from: notesData) {
            voiceNotes = notes
            defaults?.set(notesData, forKey: SharedKeys.voiceNotes)
        }
        lastSync = Date()
        defaults?.set(lastSync, forKey: SharedKeys.lastSync)
        defaults?.synchronize()
    }
}

// MARK: - WCSessionDelegate
extension SharedDataStore: WCSessionDelegate {
    nonisolated func session(_ session: WCSession,
                             activationDidCompleteWith state: WCSessionActivationState,
                             error: Error?) {
        Task { @MainActor in
            isPhoneReachable = (state == .activated)
            // Pull latest context on activation
            let ctx = session.receivedApplicationContext
            if !ctx.isEmpty { applyContext(ctx) }
        }
    }

    nonisolated func sessionReachabilityDidChange(_ session: WCSession) {
        Task { @MainActor in isPhoneReachable = session.isReachable }
    }

    nonisolated func session(_ session: WCSession,
                             didReceiveApplicationContext applicationContext: [String: Any]) {
        Task { @MainActor in applyContext(applicationContext) }
    }

    nonisolated func session(_ session: WCSession,
                             didReceiveMessage message: [String: Any]) {
        Task { @MainActor in applyContext(message) }
    }

    nonisolated func session(_ session: WCSession,
                             didReceiveUserInfo userInfo: [String: Any] = [:]) {
        Task { @MainActor in applyContext(userInfo) }
    }
}

// MARK: - Seed data (shown until iPhone syncs)
extension SampleData {
    static let seedNotes: [SharedVoiceNote] = [
        SharedVoiceNote(title: "Spill in hallway B", duration: 12,
                        date: Date().addingTimeInterval(-1800), isUrgent: true),
        SharedVoiceNote(title: "Equipment check done", duration: 8,
                        date: Date().addingTimeInterval(-5400), isUrgent: false),
        SharedVoiceNote(title: "Shift handoff notes", duration: 23,
                        date: Date().addingTimeInterval(-10800), isUrgent: false),
    ]
}
