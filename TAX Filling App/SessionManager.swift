//
//  SessionManager.swift
//   TAX Filling App
//
//  Created by Romil on 2025-12-02.
//


import Foundation
import CoreData
internal import Combine

class SessionManager: ObservableObject {
    @Published var currentUser: User?
    
    func logout() {
        currentUser = nil
    }
}
