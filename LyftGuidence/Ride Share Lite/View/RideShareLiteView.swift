import SwiftUI
import MapKit
import CoreLocation

struct RideShareLiteView {
    @StateObject private var viewModel = RideShareLiteViewModel()
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    @State private var selectedRide: RequestRidePin? = nil
    @State private var isAnimating = false
    @State private var displayMapType: DisplayMapType = .showVehicles
    @State private var showRideInfo = false
    @State private var isRiderCancelTheRide = false
    @State private var route: MKRoute?
    
    public init() {
        
    }
    
    private func colorForType(_ type: String) -> Color {
        switch type.lowercased() {
        case "car": return .blue
        case "bike": return .green
        case "scooter": return .orange
        default: return .gray
        }
    }
    
    private func iconForType(_ type: String) -> String {
        switch type.lowercased() {
        case "car": return "car.fill"
        case "bike": return "bicycle"
        case "scooter": return "scooter"
        default: return "mappin.circle.fill"
        }
    }
    
    private func getDirections(from pickupPoint: CLLocationCoordinate2D, to dropOffPoint: CLLocationCoordinate2D)  {
        let request = MKDirections.Request()
        request.source = MKMapItem(placemark: MKPlacemark(coordinate: pickupPoint))
        request.destination = MKMapItem(placemark: MKPlacemark(coordinate: dropOffPoint))
        request.transportType = .walking
        
        let directions = MKDirections(request: request)
        directions.calculate { response, error in
            if let route = response?.routes.first {
                self.route = route
            }
        }
    }
}

extension RideShareLiteView: View {
    var body: some View {
        ZStack {
            
            renderMap()
            
            HStack(spacing: .zero) {
                filters
                    .padding()
                
            }
            .frame(maxWidth: .infinity,
                   maxHeight: .infinity,
                   alignment: .topLeading)
            
            lookRideStatus
                .frame(maxWidth: .infinity,
                       maxHeight: .infinity,
                       alignment: .topTrailing)
                .padding(.top, 100)
                .padding(.trailing, 16)
            
            displayLoadingMessage()
        }
    }
}

// MARK: - Map Views
extension RideShareLiteView {
    
    @ViewBuilder
    private func renderMap() -> some View {
        Group {
            switch displayMapType {
            case .showVehicles:
                renderVehiclesMap
            case .showRideStatus:
                renderRideStatusMap
            case .showRequestARide:
                requestARideAndDrawPolinomialLine
            }
        }
    }
    
    @ViewBuilder
    private var renderVehiclesMap: some View {
        Map(coordinateRegion: $region, annotationItems: viewModel.vehiclesPins) { pin in
            MapAnnotation(coordinate: pin.coordinates) {
                VStack {
                    Image(systemName: iconForType(pin.type))
                        .font(.title)
                        .foregroundColor(colorForType(pin.type))
                    Text(pin.type.capitalized)
                        .font(.caption2)
                        .fixedSize()
                    
                    Text("\(pin.eta) min")
                        .font(.caption2)
                        .padding(4)
                        .background(.black.opacity(0.7))
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                }
                .frame(width: 50, height: 90)
                .background(.white)
            }
        }
        .task {
            await viewModel.fetchVehicles()
        }
    }
    
    @ViewBuilder
    private var renderRideStatusMap: some View {
        Map(coordinateRegion: $region, annotationItems: viewModel.ridePins) { pin in

            MapAnnotation(coordinate: pin.coordinates) {
                VStack {
                    Image(systemName: iconForType(pin.type))
                        .font(.title)
                        .foregroundColor(colorForType(pin.type))
                    
                    Text(pin.label.uppercased())
                        .font(.caption2)
                        .fixedSize()
                    
                    Text(pin.type.capitalized)
                        .font(.caption2)
                        .fixedSize()
                    
                    Text("\(pin.eta) min")
                        .font(.caption2)
                        .padding(4)
                        .background(.black.opacity(0.7))
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                }
                .frame(width: 50, height: 90)
                .background(.white)
            }

        }
        .task {
            await viewModel.fetchVehicles()
        }
    }
    
    private var requestARideAndDrawPolinomialLine: some View {
        Map {
            ForEach(viewModel.rideRequests, id: \.id) { points in
                Annotation(points.label ?? "" , coordinate: points.coordinates) {
                    VStack {
                        Image(systemName: "mappin.circle.fill")
                            .font(.title)
                            .foregroundColor(.red)
                        Text(points.label ?? "")
                            .font(.caption2)
                            .fixedSize()
                    }
                    .onTapGesture {
                        viewModel.showCancelRide = true
                        showRideInfo.toggle()
                        selectedRide = points
                        if let pickupPoint = viewModel.rideRequests.first(where:{ $0.label == "Pick Up"}),
                           let dropOff = viewModel.rideRequests.first(where: { $0.label == "Drop Off"}) {
                            getDirections(from: pickupPoint.coordinates, to: dropOff.coordinates)
                        }
                    }
                }
            }
            
            if let route {
                MapPolyline(route)
                    .stroke(.blue, lineWidth: 6)
            }
        }.alert(isPresented: $showRideInfo) {
            displayAlert(
                selectedRide?.label ,
                selectedRide?.vehicleType,
                selectedRide?.driver?.name,
                selectedRide?.status,
                selectedRide?.etaMinutes
            )
        }
        .alert(isPresented: $isRiderCancelTheRide) {
            displayAlert(
                "Canceled Ride" ,
                selectedRide?.vehicleType,
                selectedRide?.driver?.name,
                "canceled_ride_request",
                0
            )
        }
    }
    
    private func displayAlert(
        _ title: String?,
        _ vehicle: String?,
        _ driverName: String?,
        _ status: String?,
        _ etaMinutes: Int?
    ) -> Alert {
        if title == "Driver" || title == "Canceled Ride" {
            return .init(
                title: Text("\(title ?? ""): \(driverName ?? "")"),
                message: Text("""
                Status: \(status ?? "")
                Vehicle: \(vehicle ?? "")
                ETA: \(etaMinutes ?? 0) min
            """),
                dismissButton: .default(Text("Cerrar"))
                
            )
        } else {
            return .init(
                title: Text("\(title ?? "") "),
                message: Text("""
                Status: \(status ?? "")
                Vehicle: \(vehicle ?? "")
                ETA: \(etaMinutes ?? 0) min
            """),
                dismissButton: .default(Text("Cerrar"))
                
            )
        }
    }


}

// MARK: - Filters and Actions

extension RideShareLiteView {
    
    @ViewBuilder
    private func displayLoadingMessage() -> some View {
        if viewModel.isLoading {
            ZStack {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                
                VStack(spacing: 16) {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                        .scaleEffect(2.0)
                    
                    Text("Buscando Conductor...")
                        .font(.headline)
                        .foregroundColor(.black)
                        .scaleEffect(isAnimating ? 1.05 : 1.0)
                }
                .padding(100)
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 10)
                .onAppear {
                    withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                        isAnimating = true
                    }
                }
            }
        } else {
            EmptyView()
        }
    }
    
    
    @ViewBuilder
    private var filters: some View {
        ForEach(MapFilters.allCases, id: \.self) { filter in
            Text("\(filter.filterName)")
                .frame(width: 80, height: 40)
                .background(.white)
                .clipShape(Capsule())
                .onTapGesture {
                    viewModel.filterAnnotations(apply: filter.filterName)
                }
        }
    }
    
    private var lookRideStatus: some View {
        VStack(spacing: 10) {
            actionButton("Look Rides Status") {
                Task {
                    displayMapType = .showRideStatus
                    await viewModel.fetchRideStatus()
                    
                }
            }
            
            actionButton("Find a ride") {
                Task {
                    displayMapType = .showRequestARide
                    await viewModel.postRideRequest()
                    
                }
            }
            
            actionButton("Reset Map") {
                Task {
                    displayMapType = .showVehicles
                }
            }
            
            actionButton("Cancel Ride") {
                isRiderCancelTheRide.toggle()
                Task {
                    await viewModel.cancelRide(for: selectedRide?.driver?.name ?? "" )
                }
            }
            .background(!viewModel.showCancelRide ?  .white : .gray.opacity(0.5) )
            .disabled(!viewModel.showCancelRide)
            
        }
    }
    
    private func actionButton(_ title: String, action: @escaping () -> Void) -> some View  {
        Button {
            action()
        } label: {
            
            Text(title)
                .frame(width: 170, height: 40)
                .background(.white)
                .clipShape(Capsule())
            
        }
    }
}


extension RideShareLiteView {
    
}

#Preview {
    RideShareLiteView()
}
