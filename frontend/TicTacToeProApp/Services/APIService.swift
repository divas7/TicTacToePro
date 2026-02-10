import Foundation

enum APIError: Error {
    case invalidURL
    case networkError(Error)
    case decodingError(Error)
}

class APIService {
    static let shared = APIService()
    private let baseURL = "http://localhost:8000"
    
    private init() {}
    
    func fetchScores(completion: @escaping (Result<[Score], APIError>) -> Void) {
        guard let url = URL(string: "\(baseURL)/scores/") else {
            completion(.failure(.invalidURL))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(.networkError(error)))
                return
            }
            
            guard let data = data else {
                // handle no data
                return
            }
            
            do {
                let scores = try JSONDecoder().decode([Score].self, from: data)
                completion(.success(scores))
            } catch {
                completion(.failure(.decodingError(error)))
            }
        }.resume()
    }
    
    // Additional methods for posting scores, getting settings, etc.
}

// Mirror backend models for decoding
struct Score: Codable, Identifiable {
    let id: Int
    let player_name: String
    let score: Int
    let date: String
}
