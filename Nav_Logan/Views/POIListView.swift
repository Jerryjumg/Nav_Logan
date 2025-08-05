//
//  POIListView.swift
//  Nav_Logan
//
//  Created by Jerry Jung on 8/4/25.
//

import SwiftUI

// MARK: - POI List View
struct POIListView: View {
    @ObservedObject var viewModel: AirportMapViewModel
    @Environment(\.dismiss) var dismiss
    
    var groupedPOIs: [String: [AirportPOI]] {
        Dictionary(grouping: viewModel.allPOIs.filter {
            $0.floor == viewModel.selectedFloor || $0.floor == 0
        }, by: { $0.terminalSection })
    }
    
    var body: some View {
        NavigationView {
            List {
                ForEach(groupedPOIs.keys.sorted(), id: \.self) { terminal in
                    Section("Terminal \(terminal)") {
                        ForEach(groupedPOIs[terminal] ?? []) { poi in
                            HStack {
                                Image(systemName: poi.type.systemImage)
                                    .foregroundColor(poi.type.color)
                                    .frame(width: 30)
                                
                                VStack(alignment: .leading) {
                                    Text(poi.name)
                                        .font(.headline)
                                    Text(poi.type.rawValue)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                if poi.id == viewModel.startPoint?.id {
                                    Text("START")
                                        .font(.caption)
                                        .foregroundColor(.green)
                                } else if poi.id == viewModel.endPoint?.id {
                                    Text("END")
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                viewModel.selectPOI(poi)
                                dismiss()
                            }
                        }
                    }
                }
            }
            .navigationTitle("Locations")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
} 