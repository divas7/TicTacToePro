import Foundation

enum Player: String, Codable {
    case x = "X"
    case o = "O"
    
    var name: String {
        switch self {
        case .x: return "Player X"
        case .o: return "Player O"
        }
    }
    
    var icon: String {
        switch self {
        case .x: return "xmark"
        case .o: return "circle"
        }
    }
}
