//
//  AirportModels.swift
//  Nav_Logan
//
//  Created by Jerry Jung on 8/4/25.
//

import SwiftUI
import MapKit
import CoreLocation

// MARK: - Data Models
struct AirportPOI: Identifiable {
    let id = UUID()
    let name: String
    let type: POIType
    let coordinate: CLLocationCoordinate2D
    let floor: Int
    let terminalSection: String
}

enum POIType: String, CaseIterable {
    case gate = "Gate"
    case restaurant = "Restaurant"
    case restroom = "Restroom"
    case security = "Security"
    case shop = "Shop"
    case elevator = "Elevator"
    case entrance = "Entrance"
    
    var systemImage: String {
        switch self {
        case .gate: return "airplane"
        case .restaurant: return "fork.knife"
        case .restroom: return "figure.stand"
        case .security: return "shield.checkered"
        case .shop: return "bag"
        case .elevator: return "arrow.up.arrow.down.square"
        case .entrance: return "door.left.hand.open"
        }
    }
    
    var color: Color {
        switch self {
        case .gate: return .blue
        case .restaurant: return .orange
        case .restroom: return .purple
        case .security: return .red
        case .shop: return .green
        case .elevator: return .yellow
        case .entrance: return .teal
        }
    }
}

// MARK: - Map Annotation
struct POIAnnotation: Identifiable {
    let id = UUID()
    let poi: AirportPOI
} 