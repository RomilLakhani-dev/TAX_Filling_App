//
//  TAX_Filling_AppApp.swift
//   TAX Filling App
//
//  Created by Romil on 2025-12-02.
//

import SwiftUI
import CoreData

@main
struct MAP_523_Assignment_04_TAX_Filling_AppApp: App {
    let persistenceController = PersistenceController.shared
    
    @StateObject var session = SessionManager()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                if let user = session.currentUser {
                    if user.userType == "Admin" {
                        AdminHomeView()
                            .environmentObject(session)
                            .environment(\.managedObjectContext, persistenceController.container.viewContext)
                    } else {
                        CustomerHomeView()
                            .environmentObject(session)
                            .environment(\.managedObjectContext, persistenceController.container.viewContext)
                    }
                } else {
                    LoginView()
                        .environmentObject(session)
                        .environment(\.managedObjectContext, persistenceController.container.viewContext)
                }
            }
        }
    }
}
