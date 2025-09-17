
import Foundation

struct DummyJSONResponse: Codable {
    let todos: [DummyTask]
}

struct DummyTask: Codable {
    let id: Int
    let todo: String
    let completed: Bool
    let userId: Int
}

class APIService {
    static let shared = APIService()
    
    private let baseURL = "https://dummyjson.com"
    
    private init() {}
    
    func fetchTasks(completion: @escaping (Result<[Task], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/todos") else {
            completion(.failure(APIError.invalidURL))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    completion(.failure(APIError.noData))
                }
                return
            }
            
            do {
                let response = try JSONDecoder().decode(DummyJSONResponse.self, from: data)
                let tasks = response.todos.map { dummyTask in
                    Task(
                        title: dummyTask.todo,
                        description: "Задача из API (ID: \(dummyTask.id))",
                        isCompleted: dummyTask.completed,
                        date: Date()
                    )
                }
                
                DispatchQueue.main.async {
                    completion(.success(tasks))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }
        }.resume()
    }
}

enum APIError: Error, LocalizedError {
    case invalidURL
    case noData
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Неверный URL"
        case .noData:
            return "Нет данных"
        }
    }
}
