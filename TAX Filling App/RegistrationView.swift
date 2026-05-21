//
//  RegistrationView.swift
//   TAX Filling App
//
//  Created by Romil on 2025-12-02.
//
import SwiftUI
import CoreData
import CoreLocation

struct RegistrationView: View {
    @Environment(\.managedObjectContext) var viewContext
    @Environment(\.dismiss) var dismiss
    
    // Personal Info
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var phone = ""
    
    // Address
    @State private var street = ""
    @State private var suite = ""
    @State private var city = ""
    @State private var zipcode = ""
    
    // Company Info
    @State private var companyName = ""
    @State private var companyCatchPhrase = ""
    @State private var companyBS = ""
    @State private var website = ""
    
    @State private var errorMessage = ""
    
    var body: some View {
        Form {
            Section("Personal Info") {
                TextField("Name", text: $name)
                TextField("Email", text: $email)
                    .textInputAutocapitalization(.never)
                SecureField("Password", text: $password)
                TextField("Phone", text: $phone)
            }
            
            Section("Address") {
                TextField("Street", text: $street)
                TextField("Suite", text: $suite)
                TextField("City", text: $city)
                TextField("Zipcode", text: $zipcode)
            }
            
            Section("Company Info") {
                TextField("Company Name", text: $companyName)
                TextField("Catch Phrase", text: $companyCatchPhrase)
                TextField("BS", text: $companyBS)
                TextField("Website", text: $website)
            }
            
            Section {
                Button("Register") {
                    register()
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
            
            if !errorMessage.isEmpty {
                Section {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
            }
        }
        .navigationTitle("Register")
    }
    
    private func register() {
        let newUser = User(context: viewContext)
        newUser.id = UUID()
        newUser.name = name
        newUser.email = email
        newUser.password = password
        newUser.phone = phone
        newUser.street = street
        newUser.suite = suite
        newUser.city = city
        newUser.zipcode = zipcode
        newUser.userType = "Customer"
        newUser.processStatus = ProcessStatus.awaited.rawValue
        newUser.companyName = companyName
        newUser.companyCatchPhrase = companyCatchPhrase
        newUser.companyBS = companyBS
        newUser.website = website
        
        // Forward geocoding
        let fullAddress = "\(street), \(suite), \(city), \(zipcode)"
        geocodeAddress(address: fullAddress) { coordinate in
            DispatchQueue.main.async {
                newUser.lat = coordinate?.latitude ?? 0
                newUser.lng = coordinate?.longitude ?? 0
                
                do {
                    try viewContext.save()
                    dismiss()
                } catch {
                    print("Core Data save error: \(error.localizedDescription)")
                    errorMessage = "Failed to save user: \(error.localizedDescription)"
                }
            }
        }
    }
    

    
}
