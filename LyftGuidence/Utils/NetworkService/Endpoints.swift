import Foundation

public enum Endpoints: Hashable {
    case shuttle
    case micromobility
    case trips
    case orders
    case vehicles
    
    public var subDirectoryName: String {
        switch self {
        case .shuttle: return "HotelShuttle"
        case .micromobility: return "Micromobility"
        case .trips: return "Trips"
        case .orders: return "Orders"
        case .vehicles: return "Vehicles"
        }
    }
    
    
}
