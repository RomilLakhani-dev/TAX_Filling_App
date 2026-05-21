//
//  CustomerHomeView.swift
//   TAX Filling App
//
//  Created by Romil on 2025-12-02.
//
import SwiftUI
import CoreData

struct CustomerHomeView: View {
    @EnvironmentObject var session: SessionManager
    @Environment(\.managedObjectContext) var viewContext
    
    @State private var name: String = ""
    @State private var phone: String = ""
    @State private var email: String = ""
    @State private var street: String = ""
    @State private var suite: String = ""
    @State private var city: String = ""
    @State private var zipcode: String = ""
    
    @State private var companyName: String = ""
    @State private var companyCatchPhrase: String = ""
    @State private var companyBS: String = ""
    @State private var website: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Personal Info") {
                    TextField("Name", text: $name)
                    TextField("Phone", text: $phone)
                    Text("\(email)")
                        .foregroundColor(.gray)
                }
                
                Section("Address") {
                    TextField("Street", text: $street)
                    TextField("Suite", text: $suite)
                    TextField("City", text: $city)
                    TextField("ZIP / PIN", text: $zipcode)
                }
                
                Section("Company Info") {
                    TextField("Company Name", text: $companyName)
                    TextField("Catch Phrase", text: $companyCatchPhrase)
                    TextField("BS", text: $companyBS)
                    TextField("Website", text: $website)
                }
                
                Section("Process Status") {
                    HStack {
                        Text("Status:")
                        Spacer()
                        if let statusRaw = session.currentUser?.processStatus,
                           let status = ProcessStatus(rawValue: statusRaw) {
                            Text(statusRaw)
                                .foregroundColor(status.color)
                                .bold()
                        } else {
                            Text("Unknown")
                        }
                    }
                }
                
                Section {
                    Button("Save Changes") {
                        updateDetails()
                    }
                }
            }
            .navigationTitle("Your Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Logout") {
                        session.logout()
                    }
                }
            }
            .onAppear(perform: loadDetails)
        }
    }
    
    func loadDetails() {
        guard let user = session.currentUser else { return }
        name = user.name ?? ""
        phone = user.phone ?? ""
        email = user.email ?? ""
        street = user.street ?? ""
        suite = user.suite ?? ""
        city = user.city ?? ""
        zipcode = user.zipcode ?? ""
        companyName = user.companyName ?? ""
        companyCatchPhrase = user.companyCatchPhrase ?? ""
        companyBS = user.companyBS ?? ""
        website = user.website ?? ""
    }
    
    func updateDetails() {
        guard let user = session.currentUser else { return }
        user.name = name
        user.phone = phone
        user.street = street
        user.suite = suite
        user.city = city
        user.zipcode = zipcode
        user.companyName = companyName
        user.companyCatchPhrase = companyCatchPhrase
        user.companyBS = companyBS
        user.website = website
        
        do {
            try viewContext.save()
        } catch {
            print("Failed to save user details: \(error.localizedDescription)")
        }
    }
}

