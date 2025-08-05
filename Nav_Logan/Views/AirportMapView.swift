//
//  AirportMapView.swift
//  Nav_Logan
//
//  Created by Jerry Jung on 8/4/25.
//

import SwiftUI
import MapKit
import CoreLocation

// MARK: - MapKit View
struct AirportMapView: UIViewRepresentable {
    @ObservedObject var viewModel: AirportMapViewModel
    
    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator
        mapView.showsBuildings = true
        mapView.showsCompass = true
        mapView.showsScale = true
        mapView.isPitchEnabled = false // Keep map flat for indoor navigation
        
        // Enable indoor maps if available
        if #available(iOS 13.0, *) {
            mapView.pointOfInterestFilter = .includingAll
        }
        
        // Configure for indoor use
        mapView.mapType = .standard
        // Note: Indoor maps are automatic in MapKit when available
        
        return mapView
    }
    
    func updateUIView(_ mapView: MKMapView, context: Context) {
        // Update region
        mapView.setRegion(viewModel.region, animated: true)
        
        // Clear existing annotations and overlays
        mapView.removeAnnotations(mapView.annotations)
        mapView.removeOverlays(mapView.overlays)
        
        // Add POI annotations
        for annotation in viewModel.annotations {
            let mkAnnotation = MKPointAnnotation()
            mkAnnotation.coordinate = annotation.poi.coordinate
            mkAnnotation.title = annotation.poi.name
            mkAnnotation.subtitle = "\(annotation.poi.type.rawValue) - Floor \(annotation.poi.floor)"
            mapView.addAnnotation(mkAnnotation)
        }
        
        // Add route if exists
        if viewModel.showingRoute && !viewModel.routePath.isEmpty {
            let polyline = MKPolyline(coordinates: viewModel.routePath, count: viewModel.routePath.count)
            mapView.addOverlay(polyline)
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(viewModel: viewModel)
    }
    
    class Coordinator: NSObject, MKMapViewDelegate {
        let viewModel: AirportMapViewModel
        
        init(viewModel: AirportMapViewModel) {
            self.viewModel = viewModel
        }
        
        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            guard let annotation = annotation as? MKPointAnnotation else { return nil }
            
            let identifier = "POI"
            var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) as? MKMarkerAnnotationView
            
            if annotationView == nil {
                annotationView = MKMarkerAnnotationView(annotation: annotation, reuseIdentifier: identifier)
                annotationView?.canShowCallout = true
                
                let button = UIButton(type: .detailDisclosure)
                annotationView?.rightCalloutAccessoryView = button
            } else {
                annotationView?.annotation = annotation
            }
            
            // Find corresponding POI
            if let poi = viewModel.annotations.first(where: {
                $0.poi.coordinate.latitude == annotation.coordinate.latitude &&
                $0.poi.coordinate.longitude == annotation.coordinate.longitude
            })?.poi {
                
                // Color based on selection state
                if poi.id == viewModel.startPoint?.id {
                    annotationView?.markerTintColor = .systemGreen
                } else if poi.id == viewModel.endPoint?.id {
                    annotationView?.markerTintColor = .systemRed
                } else {
                    annotationView?.markerTintColor = UIColor(poi.type.color)
                }
                
                annotationView?.glyphImage = UIImage(systemName: poi.type.systemImage)
            }
            
            return annotationView
        }
        
        func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
            guard let annotation = view.annotation as? MKPointAnnotation else { return }
            
            // Find corresponding POI and select it
            if let poi = viewModel.annotations.first(where: {
                $0.poi.coordinate.latitude == annotation.coordinate.latitude &&
                $0.poi.coordinate.longitude == annotation.coordinate.longitude
            })?.poi {
                viewModel.selectPOI(poi)
            }
        }
        
        func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
            if let polyline = overlay as? MKPolyline {
                let renderer = MKPolylineRenderer(polyline: polyline)
                renderer.strokeColor = .systemBlue
                renderer.lineWidth = 4
                renderer.lineDashPattern = [10, 5]
                return renderer
            }
            return MKOverlayRenderer(overlay: overlay)
        }
    }
} 