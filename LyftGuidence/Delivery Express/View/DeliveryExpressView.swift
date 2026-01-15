import SwiftUI
import MapKit

struct DeliveryExpressView {
    
    @StateObject private var viewModel = DeliveryExpressViewModel()
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    @State private var orderMaptype: OrderMapType = .showCreateOrder
    
    public init() { }
}

extension DeliveryExpressView: View {
    
    var body: some View {
        ZStack {
            createOrderMap()
            displayEndpointsButtons
                .frame(maxWidth: .infinity,
                       maxHeight: .infinity,
                       alignment: .topLeading)
            
            commonFiltersButtons
                .frame(maxWidth: .infinity,
                       maxHeight: .infinity,
                       alignment: .topTrailing)
        }
    }
    
    @ViewBuilder
    private func createOrderMap() -> some View {
        Group {
            switch orderMaptype {
            case .showCreateOrder:
                createOrder
            case .showOrderStatus:
                orderMapStatus
            case .showCourier:
                couriersInMap
            }
        }
    }
    
    private var createOrder: some View {
        Map(initialPosition: .region(region)) {
            ForEach(viewModel.createOrder, id: \.uniqueId) { order  in
                Annotation(order.label ?? "", coordinate: order.coordinates) {
                    VStack {
                        Image("backpack")
                            .font(.title)
                            .foregroundColor(.red)
                        Text("\(order.packageType ?? "") ")
                            .font(.body)
                        Text("order by : Jael")
                            .fixedSize(horizontal: true, vertical: true)
                            .font(.body)
                    }
                    .frame(width: 100, height: 120)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    
                }
            }
        }
        .task {
            await viewModel.placeOrder()
        }
    }
    
    private var orderMapStatus: some View {
        Map(initialPosition: .region(region)) {
            ForEach(viewModel.listOfOrderStatus,id: \.id) { orderStatus in
                Annotation(orderStatus.label ?? "", coordinate: orderStatus.coordinates) {
                    VStack {
                        Image("backpack")
                            .font(.title)
                            .foregroundColor(.red)
                        Text("\(orderStatus.label ?? "" )")
                    }
                }
            }
        }
        .alert(isPresented: $viewModel.isAlertPresented) {
            displayAlert(title: "", message: "")
        }
    }
    
    private var couriersInMap: some View {
        Map(initialPosition: .region(region)) {
            ForEach(viewModel.listOfCouriers, id: \.id) { courier in
                Annotation("\(courier.name )", coordinate: courier.coordinates) {
                    VStack {
                        Text("\(courier.id)")
                        Text("\(courier.name )")
                        
                        Image(systemName: viewModel.iconForType(courier.vehicle ))
                            .font(.title)
                            .background(.green)
                    }
                }
            }
        }
    }
    
    private var listOfOrders: some View {
        VStack {
            List {
                ForEach(viewModel.listOfOrderStatus, id: \.orderId) { order in
                
                    
                }
                
                .onDelete(perform: viewModel.deleteOrder(from:))
                .onMove(perform: viewModel.moveItem(from:to:))
                .swipeActions(edge: .leading) {
                    VStack {
                    
                    }
                }
            }
        }
    }
}

extension DeliveryExpressView {
    
    private var displayEndpointsButtons: some View {
        HStack(spacing: 16){
            deliveryButtonAction(title: "Order Status") {
                orderMaptype = .showOrderStatus
                Task {
                    await viewModel.getOrderStatus()
                }
            }
            
            deliveryButtonAction(title: "show couriers") {
                orderMaptype = .showCourier
                Task {
                    await viewModel.showCouriers()
                }
            }
           
        }
        .padding(.vertical, 15)
    }
    
    private var commonFiltersButtons: some View {
        VStack {
            deliveryButtonAction(title: "Filte for car") {
                viewModel.filterByVehicle(mapType: orderMaptype, vehicle: .car)
            }
            
            deliveryButtonAction(title: "Filter for bike") {
                viewModel.filterByVehicle(mapType: orderMaptype, vehicle: .bike)
            }
        }
        .padding(.top, 25)
    }
    
    private func deliveryButtonAction(title: String, action: @escaping () -> Void ) -> some View {
        Button(action: action) {
            Text("\(title)")
        }
        .frame(width: 120, height: 40)
        .background(.white)
        .clipShape(.capsule)

    }
    
    private func displayAlert(
        title: String,
        message: String
    ) -> Alert {
        Alert(
            title: Text(title),
            message: Text(message),
            dismissButton: .cancel()
        )
    }
}

#Preview {
    DeliveryExpressView()
}
