import SwiftUI
import Combine

class GameViewModel: ObservableObject {
    @Published var game: Game
    @Published var scores: [String: Int] = ["Player X": 0, "Player O": 0]
    @Published var alertItem: AlertItem?
    
    init() {
        self.game = Game()
    }
    
    func processPlayerMove(for position: Int) {
        // Validation
        if isSquareOccupied(in: game.moves, forIndex: position) { return }
        
        // Human Move
        game.moves[position] = Move(id: position, player: game.activePlayer, boardIndex: position)
        
        // check for win or draw
        if checkWinCondition(for: game.activePlayer, in: game.moves) {
            game.isGameOver = true
            game.winner = game.activePlayer
            scores[game.activePlayer.name, default: 0] += 1
            alertItem = AlertContext.humanWin
            return
        }
        
        if checkForDraw(in: game.moves) {
            game.isGameOver = true
            game.winner = nil
            alertItem = AlertContext.draw
            return
        }
        
        // Switch Player
        game.activePlayer = game.activePlayer == .x ? .o : .x
    }
    
    func isSquareOccupied(in moves: [Move?], forIndex index: Int) -> Bool {
        return moves.contains(where: { $0?.boardIndex == index })
    }
    
    func checkWinCondition(for player: Player, in moves: [Move?]) -> Bool {
        let winPatterns: Set<Set<Int>> = [
            [0, 1, 2], [3, 4, 5], [6, 7, 8],
            [0, 3, 6], [1, 4, 7], [2, 5, 8],
            [0, 4, 8], [2, 4, 6]
        ]
        
        let playerMoves = moves.compactMap { $0 }.filter { $0.player == player }
        let playerPositions = Set(playerMoves.map { $0.boardIndex })
        
        for pattern in winPatterns {
            if pattern.isSubset(of: playerPositions) { return true }
        }
        
        return false
    }
    
    func checkForDraw(in moves: [Move?]) -> Bool {
        return moves.compactMap { $0 }.count == 9
    }
    
    func resetGame() {
        game = Game()
        // If we wanted to keep the current active player or swap who starts, we could do it here
    }
}

// Alert Boilerplate
struct AlertItem: Identifiable {
    let id = UUID()
    var title: Text
    var message: Text
    var buttonTitle: Text
}

struct AlertContext {
    static let humanWin = AlertItem(title: Text("Game Over"),
                                    message: Text("We have a winner!"),
                                    buttonTitle: Text("Rematch"))
    
    static let draw = AlertItem(title: Text("Draw"),
                                message: Text("It's a tie!"),
                                buttonTitle: Text("Try Again"))
}
