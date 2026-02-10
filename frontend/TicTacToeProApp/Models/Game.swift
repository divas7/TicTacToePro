import Foundation

struct Game: Codable, Identifiable {
    let id: UUID
    var moves: [Move?]
    var activePlayer: Player
    var isGameOver: Bool
    var winner: Player?
    
    init() {
        self.id = UUID()
        self.moves = Array(repeating: nil, count: 9)
        self.activePlayer = .x
        self.isGameOver = false
        self.winner = nil
    }
}
