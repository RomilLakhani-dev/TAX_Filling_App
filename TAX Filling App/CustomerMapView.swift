//
//  CustomerMapView.swift
//  TAX Filling App
//
//  Created by Romil on 2025-12-02.
//


import SwiftUI
import MapKit

struct CustomerMapView: View {
    var coordinate: CLLocationCoordinate2D
    @State private var region: MKCoordinateRegion

    init(coordinate: CLLocationCoordinate2D) {
        self.coordinate = coordinate
        _region = State(initialValue: MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        ))
    }

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: [MapPin(coordinate: coordinate)]) { pin in
            MapMarker(coordinate: pin.coordinate)
        }
        .cornerRadius(8)
    }
}

struct MapPin: Identifiable {
    let id = UUID()
    var coordinate: CLLocationCoordinate2D
}


