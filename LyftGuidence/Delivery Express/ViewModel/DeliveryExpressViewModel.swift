import Foundation

@MainActor
final class DeliveryExpressViewModel: ObservableObject {
    
    @Published private(set) var createOrder: [CreateOrderPins] = []
    @Published private(set) var listOfOrderStatus = [OrderStatusPins]()
    @Published private(set) var listOfCouriers = [CourierPin]()
    @Published var isAlertPresented = false
    
    private var allCreatedOrders = [CreateOrderPins]()
    private var allListOfOrderStatus = [OrderStatusPins]()
    private var allListOfCouriers = [CourierPin]()
    private let dataService: NetworkService = .shared
    
    public func placeOrder() async {
        do {
            let orderCreated = try await dataService.retrieveInfo("orders_create", from: .orders, as: CreateOrder.self)
            
            let pickUp = CreateOrderPins(
                orderId: orderCreated.orderId ?? "",
                status: orderCreated.status ?? "",
                label: "Pick up",
                packageType: orderCreated.packageType ?? "",
                paymentStatus: orderCreated.paymentStatus ?? "",
                latitude: orderCreated.pickUp?.lat ?? 0.0,
                longitude: orderCreated.pickUp?.lng ?? 0.0
            )
            
            let dropOff = CreateOrderPins(
                orderId: orderCreated.orderId ?? "",
                status: orderCreated.status ?? "",
                label: "Drop Off",
                packageType: orderCreated.packageType ?? "",
                paymentStatus: orderCreated.paymentStatus ?? "",
                latitude: orderCreated.dropOff?.lat ?? 0.0,
                longitude: orderCreated.dropOff?.lng ?? 0.0
            )

            self.createOrder = [pickUp, dropOff]
            self.allCreatedOrders = [pickUp, dropOff]
         
        } catch {
            print("Error \(error.localizedDescription)")
        }
    }
    
    public func getOrderStatus() async{
        do {
            let orderStatus = try await dataService.retrieveInfo("orders_status", from: .orders, as: OrderStatus.self)
            let pickUp = OrderStatusPins(
                orderId: orderStatus.orderId ?? "",
                status: orderStatus.status ?? "",
                latitude: orderStatus.pickUp?.lat ?? 0.0,
                longitude: orderStatus.pickUp?.lng ?? 0.0,
                label: "Pick up",
                courier: orderStatus.courier,
                etaMinutes: orderStatus.etaMinutes ?? 0
            )
            let dropOff = OrderStatusPins(
                orderId: orderStatus.orderId ?? "",
                status: orderStatus.status ?? "",
                latitude: orderStatus.dropOff?.lat ?? 0.0,
                longitude: orderStatus.dropOff?.lng ?? 0.0,
                label: "Drop Off",
                courier: orderStatus.courier,
                etaMinutes: orderStatus.etaMinutes ?? 0
            )
            
            let courier = OrderStatusPins(
                orderId: orderStatus.orderId ?? "",
                status: orderStatus.status ?? "",
                latitude: orderStatus.courier?.lat ?? 0.0,
                longitude: orderStatus.courier?.lng ?? 0.0,
                label: orderStatus.courier?.name ?? "",
                courier: nil,
                etaMinutes: orderStatus.etaMinutes ?? 0
            )
            
            listOfOrderStatus = [pickUp, dropOff, courier]
            allListOfOrderStatus = [pickUp, dropOff, courier]
        } catch {
            print("Error \(error.localizedDescription)")
        }
    }
    
    
    public func showCouriers() async {
        do {
            let showCouriersList = try await dataService.retrieveInfo("couriers_nearby", from: .orders, as: [Courier].self)
            listOfCouriers = showCouriersList.map { courier -> CourierPin in
                    .init(
                        id: courier.id ?? "",
                        name: courier.name ?? "",
                        vehicle: courier.vehicle ?? "",
                        coordinates: courier.coordinates,
                        available: courier.available ?? false
                    )
            }
            
            allListOfCouriers = showCouriersList.map { courier -> CourierPin in
                    .init(
                        id: courier.id ?? "",
                        name: courier.name ?? "",
                        vehicle: courier.vehicle ?? "",
                        coordinates: courier.coordinates,
                        available: courier.available ?? false
                    )
            }
        } catch let error {
            print(error.localizedDescription)
        }
    }
    
    public func iconForType(_ type: String) -> String {
        switch type.lowercased() {
        case "car": return "car.fill"
        case "bike": return "bicycle"
        default: return "mappin.circle.fill"
        }
    }
    
    public func filterByVehicle(mapType type: OrderMapType, vehicle: VehicleType ) {
        
        switch type {
        case .showCreateOrder:
              createOrder = filterPins(pins: allCreatedOrders, vehicle: vehicle)
              
          case .showOrderStatus:
              listOfOrderStatus = filterPins(pins: allListOfOrderStatus, vehicle: vehicle)

          case .showCourier:
              listOfCouriers = filterPins(pins: allListOfCouriers, vehicle: vehicle)
        }
    }
 
}

extension DeliveryExpressViewModel {
    private func filterPins<T: VehicleFilterProtocol>(
        pins: [T],
        vehicle: VehicleType
    ) -> [T] {
        pins.filter{ $0.vehicleType == vehicle}
    }
}

extension DeliveryExpressViewModel {
    
    public func deleteOrder(from index: IndexSet) {
        
    }
    
    public func moveItem(from index: IndexSet , to newIndex: Int) {
        
    }
}
