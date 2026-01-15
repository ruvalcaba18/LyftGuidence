import Foundation
import CoreLocation

public struct CourierPin: Identifiable, VehicleFilterProtocol {
    
    public let id: String
    public let name: String
    public let vehicle: String
    public let coordinates: CLLocationCoordinate2D
    public let available: Bool
    
    public init(
        id: String,
        name: String,
        vehicle: String,
        coordinates: CLLocationCoordinate2D,
        available: Bool
    ) {
        self.id = id
        self.name = name
        self.vehicle = vehicle
        self.coordinates = coordinates
        self.available = available
    }
    
    public var vehicleType: VehicleType? {
        VehicleType(rawValue: vehicle.lowercased())
    }
    
}
