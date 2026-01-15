import Foundation
import CoreLocation

public struct VehiclePin: Identifiable {
    public let id = UUID()
    let name: String
    let latitude: Double
    let longitude: Double
    let type: String
    let eta: Int
    
    var coordinates: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
