import Foundation

public final class NetworkService {
    
    public static let shared = NetworkService()
    private let decoder = JSONDecoder()
    public var mockScenario: MockScenario = .success
    private var mockDelay: TimeInterval = 1.0
    
    public enum MockScenario {
        case success // 200
        case clientError // 400-499
        case serverError // 500-599
        case networkError // Timeout, etc.
        case specificStatusCode(statusCode: Int)
    }
    
    private init() { }
    
    public func retrieveInfo<T: Decodable>(
        _ filename: String,
        from endpoint: Endpoints,
        as type: T.Type,
        simulateHTTPCode: Bool = true
    ) async throws -> T {
        
        try await Task.sleep(nanoseconds: UInt64(mockDelay * 1_000_000_000))
        
        if simulateHTTPCode {
            try simulateHTTPResponse()
        }
        
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            print("❌ Archivo \(filename).json no encontrado en \(endpoint.subDirectoryName)")
            throw NetworkErrors.fileNotFind
        }
        
        do {
            let data = try Data(contentsOf: url)
            return try decoder.decode(type.self, from: data)
        } catch {
            print("❌ Error al decodificar \(filename).json: \(error)")
            throw NetworkErrors.decodeError
        }
    }
    
    public func retrieveArrayOfInfo<T: Decodable>(
        _ filename: String,
        from endpoint: Endpoints,
        as type: [T].Type,
        simulateHTTPCode: Bool = true
    ) async throws -> [T] {
        
        try await Task.sleep(nanoseconds: UInt64(mockDelay * 1_000_000_000))
        
        if simulateHTTPCode {
            try simulateHTTPResponse()
        }
        
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            print("❌ Archivo \(filename).json no encontrado en \(endpoint.subDirectoryName)")
            throw NetworkErrors.fileNotFind
        }
        
        do {
            let data = try Data(contentsOf: url)
            return try decoder.decode(type.self, from: data)
        } catch {
            print("❌ Error al decodificar \(filename).json: \(error)")
            throw NetworkErrors.decodeError
        }
    }
    
    private func simulateHTTPResponse() throws {
          switch mockScenario {
          case .success:
              break // No hacemos nada, todo funciona bien (200)
              
          case .clientError:
              // Simular error 400-499
              let possibleErrors = [400, 401, 403, 404, 409, 422]
              let randomError = possibleErrors.randomElement() ?? 400
              throw HTTPError(statusCode: randomError, message: "Client Error")
              
          case .serverError:
              // Simular error 500-599
              let possibleErrors = [500, 502, 503, 504]
              let randomError = possibleErrors.randomElement() ?? 500
              throw HTTPError(statusCode: randomError, message: "Server Error")
              
          case .networkError:
              throw NetworkErrors.networkError
              
          case .specificStatusCode(let code):
              throw HTTPError(statusCode: code, message: "Custom HTTP \(code)")
          }
      }
      

}

