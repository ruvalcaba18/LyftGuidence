import Foundation
import CoreLocation

public struct OrderStatusPins: Identifiable, VehicleFilterProtocol, Equatable {

    public let orderId: String?
    public let status: String?
    public let latitude: Double?
    public let longitude: Double?
    public let label: String?
    public let courier: Courier?
    public let etaMinutes: Int?
    
    public enum CodingKeys: String, CodingKey {
        case orderId
        case status
        case latitude
        case longitude
        case label
        case courier
        case etaMinutes = "eta_minutes"
    }
    
    public var id: String {
        "\(orderId ?? UUID().uuidString)-\(label ?? "")"
    }
    
    public var coordinates: CLLocationCoordinate2D {
        .init(latitude: latitude ?? 0.0, longitude: longitude ?? 0.0)
    }
    
    public var vehicleType: VehicleType? {
        guard let vehicle = courier?.vehicle else {
            return nil
        }
        
        return VehicleType(rawValue: vehicle.lowercased())
    }
    
    public static func == (lhs: OrderStatusPins, rhs: OrderStatusPins) -> Bool {
        lhs.id == rhs.id &&
        lhs.coordinates.latitude == rhs.coordinates.latitude &&
        lhs.coordinates.longitude == rhs.coordinates.longitude &&
        lhs.courier == rhs.courier &&
        lhs.label == rhs.label &&
        lhs.latitude == rhs.latitude &&
        lhs.longitude == rhs.longitude &&
        lhs.etaMinutes == rhs.etaMinutes
    }
    
}
