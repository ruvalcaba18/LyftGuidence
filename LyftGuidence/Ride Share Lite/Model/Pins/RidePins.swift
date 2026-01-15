import Foundation
import CoreLocation

public struct RidePins: Identifiable {
    public let id = UUID()
    let latitude: Double
    let longitude: Double
    let status: String?
    let type: String
    let eta: Int
    let label: String
    
    var coordinates: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

}

