//
//  ContentView.swift
//  Nav_Logan
//
//  Created by Jerry Jung on 8/4/25.
//

import SwiftUI

// MARK: - Main View
struct ContentView: View {
    @StateObject private var viewModel = AirportMapViewModel()
    @State private var showingFloorPicker = false
    
    var body: some View {
        ZStack {
            // Map
            AirportMapView(viewModel: viewModel)
                .ignoresSafeArea()
            
            // UI Overlay
            VStack {
                // Header Card
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Logan Airport")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("Terminal Map")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        // Floor Picker
                        Button(action: { showingFloorPicker.toggle() }) {
                            Label("Floor \(viewModel.selectedFloor)", systemImage: "building.2")
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(20)
                        }
                    }
                    
                    // Route Display
                    if viewModel.startPoint != nil || viewModel.endPoint != nil {
                        HStack(spacing: 8) {
                            if let start = viewModel.startPoint {
                                HStack(spacing: 4) {
                                    Circle()
                                        .fill(Color.green)
                                        .frame(width: 10, height: 10)
                                    Text(start.name)
                                        .font(.caption)
                                        .lineLimit(1)
                                }
                            }
                            
                            if viewModel.startPoint != nil && viewModel.endPoint != nil {
                                Image(systemName: "arrow.right")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            
                            if let end = viewModel.endPoint {
                                HStack(spacing: 4) {
                                    Circle()
                                        .fill(Color.red)
                                        .frame(width: 10, height: 10)
                                    Text(end.name)
                                        .font(.caption)
                                        .lineLimit(1)
                                }
                            }
                            
                            Spacer()
                        }
                    }
                }
                .padding()
                .background(.regularMaterial)
                .cornerRadius(16)
                .padding()
                
                Spacer()
                
                // Route Info Card
                if viewModel.showingRoute {
                    RouteInfoView(viewModel: viewModel)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                        .padding()
                }
                
                // Action Buttons
                HStack(spacing: 16) {
                    if viewModel.startPoint != nil {
                        Button(action: viewModel.clearRoute) {
                            Label("Clear", systemImage: "xmark.circle.fill")
                                .padding()
                                .background(.regularMaterial)
                                .cornerRadius(25)
                        }
                    }
                    
                    // POI List Button
                    NavigationLink(destination: POIListView(viewModel: viewModel)) {
                        Label("All Locations", systemImage: "list.bullet")
                            .padding()
                            .background(.regularMaterial)
                            .cornerRadius(25)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
        .sheet(isPresented: $showingFloorPicker) {
            FloorPickerView(selectedFloor: $viewModel.selectedFloor)
                .presentationDetents([.height(200)])
        }
        .onChange(of: viewModel.selectedFloor) { _ in
            viewModel.updateAnnotations()
        }
        .animation(.easeInOut, value: viewModel.showingRoute)
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}
