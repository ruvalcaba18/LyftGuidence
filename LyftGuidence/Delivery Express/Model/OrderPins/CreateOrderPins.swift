import Foundation
import CoreLocation

public struct CreateOrderPins: Identifiable, VehicleFilterProtocol {
    
    public let orderId: String?
    public let status: String?
    public let label: String?
    public let packageType: String?
    public let paymentStatus: String?
    public let latitude: Double?
    public let longitude: Double?
    
    public var id: String {
        orderId ?? UUID().uuidString
    }
    
    public var vehicleType: VehicleType? {
        return nil
    }
    
    public var coordinates: CLLocationCoordinate2D {
        .init(latitude: latitude ?? 0.0 , longitude: longitude  ?? 0.0)
    }
    
    public var uniqueId: String {
        "\(orderId ?? UUID().uuidString)-\(label ?? "")"
    }
}
