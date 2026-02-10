import Foundation

class StorageService {
    static let shared = StorageService()
    
    private let kScoresKey = "stored_scores"
    private let kSettingsKey = "stored_settings"
    
    private init() {}
    
    func saveScore(player: String, score: Int) {
        // Implementation for local saving (simplified)
        // In a real app, this would be more robust
        print("Saving score locally: \(player) - \(score)")
    }
    
    func getScores() -> [(String, Int)] {
        // Return dummy data for now
        return [("Player 1", 10), ("Player 2", 5)]
    }
    
    func saveSettings(difficulty: String, sound: Bool, darkMode: Bool) {
        let defaults = UserDefaults.standard
        defaults.set(difficulty, forKey: "difficulty")
        defaults.set(sound, forKey: "sound")
        defaults.set(darkMode, forKey: "darkMode")
    }
    
    func getSettings() -> (String, Bool, Bool) {
        let defaults = UserDefaults.standard
        return (
            defaults.string(forKey: "difficulty") ?? "medium",
            defaults.bool(forKey: "sound"),
            defaults.bool(forKey: "darkMode")
        )
    }
}
