import Foundation

public enum MapFilters: CaseIterable, Hashable {
    
    case bike
    case car
    case scooter
    
    public var filterName: String {
        switch self {
        case .bike: return "bike"
        case .car: return "car"
        case .scooter: return "scooter"
        }
    }
}
