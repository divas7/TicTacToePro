import Foundation

struct Move: Codable, Identifiable {
    let id: Int
    let player: Player
    let boardIndex: Int
    
    var indicator: String {
        return player.icon
    }
}
