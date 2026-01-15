import Foundation
import CoreLocation

public protocol VehicleFilterProtocol {
    var coordinates: CLLocationCoordinate2D { get}
    var vehicleType: VehicleType? { get }
}
