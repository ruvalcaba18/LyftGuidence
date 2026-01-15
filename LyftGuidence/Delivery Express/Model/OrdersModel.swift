import Foundation
import CoreLocation

public struct CreateOrder: Codable, Identifiable {
    public let orderId: String?
    public let status: String?
    public let pickUp: PickUp?
    public let dropOff: DropOff?
    public let packageType: String?
    public let paymentStatus: String?
    
    public var id: String {
        orderId ?? UUID().uuidString
    }
    
    enum CodingKeys: String, CodingKey {
        case orderId
        case status
        case pickUp = "pickUp"   
        case dropOff = "dropOff"
        case packageType
        case paymentStatus
    }
}

public struct OrderStatus: Codable, Identifiable {
    
    public let orderId: String?
    public let status: String?
    public let pickUp: PickUp?
    public let dropOff: DropOff?
    public let courier: Courier?
    public let etaMinutes: Int?
    
    public enum codingKeys: String, CodingKey {
        case orderId
        case status
        case pickUp
        case dropOff
        case courier
        case etaMinutes = "eta_minutes"
    }
    
    public var id: String {
        orderId ?? UUID().uuidString
    }
    
}

public struct Courier: Codable, Identifiable, Equatable {
    public let id: String?
    public let name: String?
    public let vehicle: String?
    public let lat: Double?
    public let lng: Double?
    public let available: Bool?
    
    public var coordinates: CLLocationCoordinate2D {
        .init(latitude: lat ?? 0.0,
                               longitude: lng ?? 0.0)
    }
}

public struct NearByOrderStatus: Codable {
    
    public let id: String?
    public let name: String?
    public let vehicle: String?
    public let lat: Double?
    public let lng: Double?
    public let available: Bool?
    
    public var coordinates: CLLocationCoordinate2D {
        CLLocationCoordinate2D(
            latitude: lat ?? 0.0,
            longitude: lng ?? 0.0
        )
    }
}


public struct CancelOrder: Codable, Identifiable {
    public let orderId: String?
    public let status: String?
    public let cancelReason: String?
    public let refundProcessed: Bool?
    
    public var id: String? {
        orderId ?? UUID().uuidString
    }
}

public struct TrackOrder: Codable, Identifiable {
    public let orderId: String?
    public let courier: Courier?
    public let route: [OrderRoute]?
    public let etaMinutes: Int?
    
    public var id: String {
        orderId ?? UUID().uuidString
    }
    
    public enum CodingKeys: String, CodingKey {
        case orderId
        case courier
        case route
        case etaMinutes = "eta_minutes"
    }
}

public struct OrderRoute: Codable {
    public let lat: Double?
    public let lng: Double?
    
    public var coordinates: CLLocationCoordinate2D {
        .init(latitude: lat ?? 0.0, longitude: lng ?? 0.0)
    }
}

public struct OrderHistory: Codable, Identifiable {
    public let userId: String?
    public let history: [History]?
    
    public var id: String {
        userId ?? UUID().uuidString
    }
}

public struct History: Codable, Identifiable {
    public let orderId: String?
    public let status: String?
    public let pickUp: PickUp?
    public let dropOff: DropOff?
    public let completeAt: String?
    public let courier: Courier?
    
    public var id: String {
        orderId ?? UUID().uuidString
    }
    
}
