import Foundation

@MainActor
final class RideShareLiteViewModel: ObservableObject {
    
    @Published var vehiclesPins: [VehiclePin] = []
    @Published var ridePins: [RidePins] = []
    @Published var rideRequests: [RequestRidePin] = []
    @Published var isLoading = false
    @Published var showCancelRide = false
    @Published var canceledRide: CancelRide? = nil
    
    private var allVehicles: [VehiclePin] = []
    private var allRides: [RidePins] = []
    private var allRequestedRides: [RequestRidePin] = []
    
    
    private var dataService: NetworkService = .shared
    
    public init() {
        
    }
    
    public func fetchVehicles()  async {
        do {
            let vehicles = try await dataService.retrieveArrayOfInfo("vehicles_list", from: .vehicles, as: [VehicleList].self) ?? []
            let pins = vehicles.map {  v in
                VehiclePin(
                    name: v.type ?? "no name",
                    latitude: v.lat ?? 0.0,
                    longitude: v.lng ?? 0.0,
                    type: v.type ?? "",
                    eta: v.eta ?? 0
                )
            }
            
            self.allVehicles = pins
            self.vehiclesPins = pins
        } catch {
            
        }
    }
    
    public func filterAnnotations(apply filter: String) {
        if vehiclesPins.count == 1 {
            resetFilters()
        }
        vehiclesPins = allVehicles.filter { $0.name == filter }
    }
    
    public func resetFilters() {
        vehiclesPins = allVehicles
    }
    
    public func fetchRideStatus() async {
        do {
            
             let rideStatus = try await dataService.retrieveInfo("ride_request", from: .vehicles, as: RideRequest.self)
            
            let pickup = RidePins(
                latitude: rideStatus.pickup.lat ?? 0.0,
                longitude: rideStatus.pickup.lng ?? 0.0,
                status: rideStatus.status ?? "",
                type: rideStatus.vehicleType ?? "",
                eta: rideStatus.etaMinutes ?? 0,
                label: "Pick Up"
            )
            
            let dropOff = RidePins(
                latitude: rideStatus.dropoff.lat ?? 0.0,
                longitude: rideStatus.dropoff.lng ?? 0.0,
                status: rideStatus.status ?? "",
                type: rideStatus.vehicleType ?? "",
                eta: rideStatus.etaMinutes ?? 0,
                label: "Drop Off"
            )
            
            if let driver = rideStatus.driver {
                let driverPin = RidePins(
                    latitude: driver.lat ?? 0.0,
                    longitude: driver.lng ?? 0.0,
                    status: rideStatus.status ?? "",
                    type: driver.vehicle ?? "",
                    eta: rideStatus.etaMinutes ?? 0,
                    label: "Driver"
                )
                self.allRides = [pickup, dropOff, driverPin]
                self.ridePins = [pickup, dropOff, driverPin]
            } else {
                self.allRides = [pickup, dropOff]
                self.ridePins = [pickup, dropOff]
            }

        } catch {
            
        }
    }
    
    public func postRideRequest() async {
        do {
            isLoading = true
            let requestARide = try await dataService.retrieveInfo("ride_status", from: .vehicles, as: RideRequest.self)
            try await Task.sleep(nanoseconds: 3_000_000_000)
            isLoading = false
            
            let pickup = RequestRidePin(
                rideId: requestARide.rideId,
                status: requestARide.status,
                label: "Pick Up",
                vehicleType: requestARide.vehicleType,
                driver: requestARide.driver,
                latitude: requestARide.pickup.lat,
                longitude: requestARide.pickup.lng,
                etaMinutes: requestARide.etaMinutes
            )
            
            let dropOff = RequestRidePin(
                rideId: requestARide.rideId,
                status: requestARide.status,
                label: "Drop Off",
                vehicleType: requestARide.vehicleType,
                driver: requestARide.driver,
                latitude: requestARide.dropoff.lat,
                longitude: requestARide.dropoff.lng,
                etaMinutes: requestARide.etaMinutes
            )
            
            if let driver = requestARide.driver{
                
                let driverPin = RequestRidePin(
                    rideId: driver.id,
                    status: requestARide.status,
                    label: "Driver",
                    vehicleType: driver.vehicle,
                    driver: driver,
                    latitude: driver.lat,
                    longitude: driver.lng,
                    etaMinutes: requestARide.etaMinutes
                )
                
                self.allRequestedRides = [pickup, dropOff, driverPin]
                self.rideRequests = [pickup, dropOff, driverPin]
            } else {
                self.allRequestedRides = [pickup, dropOff]
                self.rideRequests = [pickup, dropOff]
            }
            
        } catch {
            isLoading = false
        }

    }
    
    public func cancelRide(for driver: String) async {
        do {
            let cancelRide = try await dataService.retrieveInfo("ride_cancel", from: .vehicles, as: CancelRide.self)
            canceledRide?.setDriverName(driver: driver)
            canceledRide = cancelRide
        } catch {
            showCancelRide = false 
        }
    }
    
}
