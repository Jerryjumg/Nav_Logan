//
//  AirportMapViewModel.swift
//  Nav_Logan
//
//  Created by Jerry Jung on 8/4/25.
//

import SwiftUI
import MapKit
import CoreLocation

// MARK: - View Model
class AirportMapViewModel: ObservableObject {
    @Published var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 42.3656, longitude: -71.0096),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    )
    
    @Published var selectedFloor: Int = 1
    @Published var startPoint: AirportPOI?
    @Published var endPoint: AirportPOI?
    @Published var showingRoute = false
    @Published var routePath: [CLLocationCoordinate2D] = []
    @Published var annotations: [POIAnnotation] = []
    
    // Logan Airport POIs - Real approximate coordinates
    let allPOIs: [AirportPOI] = [
        // Terminal A - Floor 1
        AirportPOI(name: "Terminal A Entrance", type: .entrance,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36515, longitude: -71.00920),
                   floor: 1, terminalSection: "A"),
        AirportPOI(name: "Security Checkpoint A", type: .security,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36525, longitude: -71.00910),
                   floor: 1, terminalSection: "A"),
        AirportPOI(name: "Elevator A-Central", type: .elevator,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36540, longitude: -71.00900),
                   floor: 0, terminalSection: "A"), // floor 0 = all floors
        
        // Terminal A - Floor 2 (Gates)
        AirportPOI(name: "Gate A1", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36576, longitude: -71.00935),
                   floor: 2, terminalSection: "A"),
        AirportPOI(name: "Gate A2", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36584, longitude: -71.00921),
                   floor: 2, terminalSection: "A"),
        AirportPOI(name: "Gate A8", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36612, longitude: -71.00856),
                   floor: 2, terminalSection: "A"),
        AirportPOI(name: "Legal Sea Foods", type: .restaurant,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36590, longitude: -71.00890),
                   floor: 2, terminalSection: "A"),
        
        // Terminal B - Floor 1
        AirportPOI(name: "Terminal B Entrance", type: .entrance,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36480, longitude: -71.01050),
                   floor: 1, terminalSection: "B"),
        AirportPOI(name: "Security Checkpoint B", type: .security,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36490, longitude: -71.01060),
                   floor: 1, terminalSection: "B"),
        
        // Terminal B - Floor 2
        AirportPOI(name: "Gate B1", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36495, longitude: -71.01075),
                   floor: 2, terminalSection: "B"),
        AirportPOI(name: "Gate B5", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36458, longitude: -71.01156),
                   floor: 2, terminalSection: "B"),
        AirportPOI(name: "Dunkin'", type: .restaurant,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36470, longitude: -71.01100),
                   floor: 2, terminalSection: "B"),
        
        // Terminal C
        AirportPOI(name: "Gate C11", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36689, longitude: -71.01489),
                   floor: 2, terminalSection: "C"),
        AirportPOI(name: "Gate C19", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36654, longitude: -71.01672),
                   floor: 2, terminalSection: "C"),
        
        // Terminal E (International)
        AirportPOI(name: "Gate E1", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36912, longitude: -71.02145),
                   floor: 2, terminalSection: "E"),
        AirportPOI(name: "Gate E5", type: .gate,
                   coordinate: CLLocationCoordinate2D(latitude: 42.36889, longitude: -71.02234),
                   floor: 2, terminalSection: "E"),
    ]
    
    init() {
        updateAnnotations()
    }
    
    func updateAnnotations() {
        // Filter POIs by selected floor (0 = all floors)
        let filteredPOIs = allPOIs.filter { poi in
            poi.floor == selectedFloor || poi.floor == 0
        }
        
        annotations = filteredPOIs.map { POIAnnotation(poi: $0) }
    }
    
    func selectPOI(_ poi: AirportPOI) {
        if startPoint == nil {
            startPoint = poi
        } else if endPoint == nil && poi.id != startPoint?.id {
            endPoint = poi
            calculateRoute()
        } else {
            // Reset selection
            clearRoute()
            startPoint = poi
            endPoint = nil
        }
    }
    
    func clearRoute() {
        startPoint = nil
        endPoint = nil
        showingRoute = false
        routePath = []
    }
    
    private func calculateRoute() {
        guard let start = startPoint, let end = endPoint else { return }
        
        // For demo: Create a simple path
        // In production: Implement indoor pathfinding
        routePath = createDemoPath(from: start.coordinate, to: end.coordinate)
        showingRoute = true
    }
    
    private func createDemoPath(from start: CLLocationCoordinate2D, to end: CLLocationCoordinate2D) -> [CLLocationCoordinate2D] {
        // Create a multi-point path for more realistic routing
        var path: [CLLocationCoordinate2D] = []
        
        // Add start point
        path.append(start)
        
        // Add intermediate points for L-shaped path (simulating hallways)
        let midLat = (start.latitude + end.latitude) / 2
        path.append(CLLocationCoordinate2D(latitude: midLat, longitude: start.longitude))
        path.append(CLLocationCoordinate2D(latitude: midLat, longitude: end.longitude))
        
        // Add end point
        path.append(end)
        
        return path
    }
} 