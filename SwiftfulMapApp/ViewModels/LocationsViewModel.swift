//
//  LocationsViewModel.swift
//

import Foundation
import MapKit
import SwiftUI

class LocationsViewModel: ObservableObject {
    
    @Published var locations: [Location]
    
    @Published var mapLocation: Location {
        didSet {
            updateMapRegion(location: mapLocation)
        }
    }
    
    @Published var mapRegion: MKCoordinateRegion = MKCoordinateRegion()
    let mapSpan = MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)

    // ❗ iOS17 Map(position:) için gerekli kamera pozisyonu
    @Published var mapPosition: MapCameraPosition = .automatic  // ← EKLENDİ (bozmaz)
    
    @Published var showLocationList: Bool = false
    
    @Published var sheetLocation: Location? = nil
    
    init() {
        let locations = LocationsDataService.locations
        self.locations = locations
        self.mapLocation = locations.first!
        self.updateMapRegion(location: locations.first!)
    }
    
    private func updateMapRegion(location: Location) {
        withAnimation(.easeInOut) {
            
            let newRegion = MKCoordinateRegion(
                center: location.coordinates,
                span: mapSpan)

            self.mapRegion = newRegion
            
            // ❗ iOS17 Map için kamera pozisyonu güncellemesi
            self.mapPosition = .region(newRegion)   // ← EKLENDİ (sistem aynı çalışır)
        }
    }
    
    func toggleLocationList() {
        withAnimation(.easeInOut) {
            showLocationList.toggle()
        }
    }
    
    func showNextLocation(location: Location) {
        withAnimation(.easeInOut) {
            mapLocation = location
            showLocationList = false
        }
    }
    
    func nextButtonPressed() {
        guard let currentIndex = locations.firstIndex(where: { $0 == mapLocation}) else {
            return
        }
        
        let nextIndex = currentIndex + 1
        guard locations.indices.contains(nextIndex) else {
            if let first = locations.first {
                showNextLocation(location: first)
            }
            return
        }
        
        showNextLocation(location: locations[nextIndex])
    }
}
