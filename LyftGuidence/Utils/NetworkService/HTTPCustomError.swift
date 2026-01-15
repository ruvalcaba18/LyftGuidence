import Foundation

public struct HTTPError: Error {
    public let statusCode: Int
    public let message: String
    
    public init(statusCode: Int, message: String) {
        self.statusCode = statusCode
        self.message = message
    }
}
