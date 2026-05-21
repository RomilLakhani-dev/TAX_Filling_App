//
//  CustomerDetailView.swift
//  
//
//  Created by Romil on 2025-12-02.
//
import SwiftUI
import MapKit
import CoreData

struct CustomerDetailView: View {
    @ObservedObject var customer: User
    @Environment(\.managedObjectContext) var viewContext
    
    @State private var selectedStatus: ProcessStatus = .awaited
    
    var body: some View {
        Form {
            // Personal Info
            Section(header: Text("Personal Info")) {
                Text(customer.name ?? "")
                Text(customer.email ?? "")
                Text(customer.phone ?? "")
            }
            
            // Address
            Section(header: Text("Address")) {
                Text(customer.street ?? "")
                Text(customer.suite ?? "")
                Text(customer.city ?? "")
                Text(customer.zipcode ?? "")
            }
            
            // Company Info
            Section(header: Text("Company Info")) {
                Text(customer.companyName ?? "")
                Text(customer.companyCatchPhrase ?? "")
                Text(customer.companyBS ?? "")
                Text(customer.website ?? "")
            }
            
            // Process Status (editable by admin)
            Section(header: Text("Process Status")) {
                Picker("Status", selection: $selectedStatus) {
                    ForEach(ProcessStatus.allCases, id: \.self) { status in
                        Text(status.rawValue)
                    }
                }
                .pickerStyle(.menu)
                
                HStack {
                    Text("Current Status:")
                    Spacer()
                    Text(customer.processStatus ?? "")
                        .foregroundColor(ProcessStatus(rawValue: customer.processStatus ?? "")?.color)
                        .bold()
                }
            }
            
            // Location on Map
            Section(header: Text("Location")) {
                CustomerMapView(coordinate: CLLocationCoordinate2D(latitude: customer.lat, longitude: customer.lng))
                    .frame(height: 200)
                    .cornerRadius(8)
            }
            
            // Save Button
            Section {
                Button(action: saveStatus) {
                    Text("Save Status")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
        }
        .navigationTitle(customer.name ?? "")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            selectedStatus = ProcessStatus(rawValue: customer.processStatus ?? "") ?? .awaited
        }
    }
    
    private func saveStatus() {
        customer.processStatus = selectedStatus.rawValue
        do {
            try viewContext.save()
        } catch {
            print("Failed to save status: \(error.localizedDescription)")
        }
    }
}
