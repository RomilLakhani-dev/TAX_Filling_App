//
//  ProcessStatus.swift
//   TAX Filling App
//
//  Created by Romil on 2025-12-02.
//


import SwiftUI
import CoreLocation

enum ProcessStatus: String, CaseIterable {
    case awaited = "AWAITED"
    case failedToReach = "FAILEDTOREACH"
    case onboarded = "ONBOARDED"
    case inProcess = "INPROCESS"
    case completed = "COMPLETED"
    case denied = "DENIED"
    
    var color: Color {
        switch self {
        case .awaited: return Color.yellow.opacity(0.3)
        case .failedToReach: return Color.red.opacity(0.3)
        case .onboarded: return Color.green.opacity(0.3)
        case .inProcess: return Color.green.opacity(0.6)
        case .completed: return Color.green.opacity(0.9)
        case .denied: return Color.red
        }
    }
}

// Geocode address to coordinates
func geocodeAddress(address: String, completion: @escaping (CLLocationCoordinate2D?) -> Void) {
    let geocoder = CLGeocoder()
    geocoder.geocodeAddressString(address) { placemarks, error in
        if let location = placemarks?.first?.location {
            completion(location.coordinate)
        } else {
            completion(nil)
        }
    }
}
