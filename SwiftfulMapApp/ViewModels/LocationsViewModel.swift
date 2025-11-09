//
//  LocationsViewModel.swift
//  SwiftfulMapApp
//
//  Created by Harun Naçar on 9.11.2025.
//

import Foundation

class LocationsViewModel: ObservableObject {
    
    @Published var locations: [Location]
    
    init() {
        let locations = LocationsDataService.locations
        self.locations = locations
    }
}
