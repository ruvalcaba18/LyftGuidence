import SwiftUI
import CoreData

struct ContentView {
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Item.timestamp, ascending: true)],
        animation: .default)
    
    private var items: FetchedResults<Item>
    @State private var selectedProject: ProjectCase = .rideShareLite
    
    public init() {
        
    }
    
}

extension ContentView: View  {
    
    var body: some View {
        VStack {
            selecViewButtonGroup
            renderSelectedView
            
        }
    }
    
    @ViewBuilder
    private var selecViewButtonGroup: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                displayViewButton(title: "RideShare Lite", project: .rideShareLite)
                displayViewButton(title: "Delivery Express", project: .deliveryExpress)
                displayViewButton(title: "Carpool", project: .carpool)
                displayViewButton(title: "Hottel shuttle", project: .lyftHotelShuttle)
                displayViewButton(title: "Micro mobility", project: .microMobilityManager)
            }
            .padding(.horizontal, 16)
        }
        .frame(height: UIScreen().bounds.height * 0.35)
        .padding(30)
    }
    
    
    private var renderSelectedView: some View {
        Group {
            
            switch selectedProject {
            case .rideShareLite:
                RideShareLiteView()
            case .deliveryExpress:
                DeliveryExpressView()
            case .carpool:
                CarpoolView()
            case .lyftHotelShuttle:
                HotelShuttleView()
            case .microMobilityManager:
                MicroMobilityManagerView()
            }
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private func displayViewButton(title: String, project selected: ProjectCase) -> some View {
        ZStack {
            Capsule()
                .fill(.blue)
                .stroke(.black)
                .frame(minWidth: 80, maxWidth: 140, minHeight: 40)
            
            Button {
                selectedProject = selected
            } label: {
                Text(title)
                    .font(.body)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(nil)
                    .fixedSize(horizontal: true, vertical: true)
                    .padding(.horizontal, 12)
            }
            
        }
    }
    
    @ViewBuilder
    private func contentViewWithCoreData() -> some View {
        VStack {
            List {
                ForEach(items) { item in
                    NavigationLink {
                        Text("Item at \(item.timestamp!, formatter: itemFormatter)")
                    } label: {
                        Text(item.timestamp!, formatter: itemFormatter)
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
            }
            Text("Select an item")
        }
    }
    
    private func addItem() {
        withAnimation {
            let newItem = Item(context: viewContext)
            newItem.timestamp = Date()
            
            do {
                try viewContext.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }
    }
    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { items[$0] }.forEach(viewContext.delete)
            
            do {
                try viewContext.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }
    }
}

private let itemFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .medium
    return formatter
}()

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
