import Foundation
import CoreLocation

public struct RequestRidePin: Identifiable {
    public let rideId: String?
    public let status: String?
    public let label: String?
    public let vehicleType: String?
    public let driver: Driver?
    public let latitude: Double?
    public let longitude: Double?
    public let etaMinutes: Int?
    
    public var id: String {
        rideId ?? UUID().uuidString
    }
    
    public var coordinates: CLLocationCoordinate2D {
        .init(latitude: latitude ?? 0.0, longitude: longitude ?? 0.0)
    }
}
