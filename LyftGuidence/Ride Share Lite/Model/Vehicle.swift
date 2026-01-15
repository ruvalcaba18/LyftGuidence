import Foundation
import CoreLocation

// GET /vehicles?lat=&lng=&type=
public struct VehicleList: Codable, Hashable {
    let id: String?
    let type: String?
    let lat: Double?
    let lng: Double?
    let eta: Int?
}

// POST /ride/request
// ride_status.json → GET /ride/{id}
public struct RideRequest: Codable {
    let rideId: String?
    let status: String?
    let pickup: PickUp
    let dropoff: DropOff
    let vehicleType: String?
    let driver: Driver?
    let etaMinutes: Int?
    
    enum CodingKeys: String, CodingKey {
        case rideId
        case status
        case pickup
        case dropoff
        case vehicleType
        case driver
        case etaMinutes = "eta_minutes"
    }
    
}

public struct PickUp: Codable, Equatable, Hashable {
    let lat: Double?
    let lng: Double?
    let address: String?
    
    var coordinates: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: lat ?? 0.0 , longitude: lng ?? 0.0 )
    }
}

public struct DropOff: Codable, Equatable, Hashable {
    let lat: Double?
    let lng: Double?
    let address: String?
    
    var coordinates: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: lat ?? 0.0 , longitude: lng ?? 0.0)
    }
}

public struct Driver: Codable {
    let id: String?
    let name: String?
    let vehicle: String?
    let lat: Double?
    let lng: Double?
}

//  ride_cancel.json → POST /ride/{id}/cancel

public struct CancelRide: Codable {
    let rideId: String?
    let satus: String?
    let cancelReason: String?
    var driverName: String?
    public mutating func setDriverName(driver: String) {
        self.driverName = driver
    }
}
