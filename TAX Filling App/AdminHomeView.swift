import SwiftUI
import CoreData

struct AdminHomeView: View {
    @Environment(\.managedObjectContext) var viewContext
    @EnvironmentObject var session: SessionManager
    
    @FetchRequest(
        entity: User.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \User.name, ascending: true)],
        predicate: NSPredicate(format: "userType == 'Customer'")
    ) var customers: FetchedResults<User>
    
    @State private var refreshID = UUID()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(customers) { customer in
                    NavigationLink(destination: CustomerDetailView(customer: customer)
                                    .environment(\.managedObjectContext, viewContext)
                                    .onDisappear {
                                        refreshID = UUID()
                                    }
                    ) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(customer.name ?? "")
                                Text(customer.phone ?? "")
                                Text(customer.city ?? "")
                            }
                            Spacer()
                            Text(customer.processStatus ?? "")
                                .padding(4)
                                .background(ProcessStatus(rawValue: customer.processStatus ?? "")?.color)
                                .cornerRadius(4)
                        }
                        .padding()
                        .cornerRadius(8)
                    }
                }
                .onDelete(perform: deleteCustomer)
            }
            .id(refreshID)
            .animation(.default, value: refreshID)
            .navigationTitle("Customers")
            .toolbar {
                Button("Logout") {
                    session.logout()
                }
            }
        }
    }
    
    func deleteCustomer(at offsets: IndexSet) {
        offsets.map { customers[$0] }.forEach(viewContext.delete)
        try? viewContext.save()
    }
}

