//
//  Persistence.swift
//   TAX Filling App
//
//  Created by Romil on 2025-12-02.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    @MainActor
    static let preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        for _ in 0..<10 {
            let newItem = Item(context: viewContext)
            newItem.timestamp = Date()
        }
        do {
            try viewContext.save()
        } catch {
            // Replace this implementation with code to handle the error appropriately.
            // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
        return result
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "TAX_Filling_App")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.

                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true
        
        seedAdmin()
    }
    private func seedAdmin() {
            let context = container.viewContext
            
            let fetch = NSFetchRequest<NSManagedObject>(entityName: "User")
            fetch.predicate = NSPredicate(format: "userType == %@", "Admin")
            
            do {
                let existing = try context.fetch(fetch)
                if existing.isEmpty {
                    // No admin exists → create one
                    guard let entity = NSEntityDescription.entity(forEntityName: "User", in: context) else { return }
                    let admin = NSManagedObject(entity: entity, insertInto: context)
                    admin.setValue(UUID(), forKey: "id")
                    admin.setValue("Admin User", forKey: "name")
                    admin.setValue("Admin@example.com", forKey: "email")
                    admin.setValue("admin123", forKey: "password")
                    admin.setValue("Admin", forKey: "userType")
                    admin.setValue("AWAITED", forKey: "processStatus")
                    
                    try context.save()
                    print("Admin user seeded successfully")
                }
            } catch {
                print("Failed to seed admin: \(error.localizedDescription)")
            }
        }
    
}
