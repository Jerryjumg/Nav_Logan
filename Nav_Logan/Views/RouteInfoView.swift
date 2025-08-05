//
//  RouteInfoView.swift
//  Nav_Logan
//
//  Created by Jerry Jung on 8/4/25.
//

import SwiftUI

// MARK: - Route Info View
struct RouteInfoView: View {
    @ObservedObject var viewModel: AirportMapViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading) {
                    Text("Route Information")
                        .font(.headline)
                    
                    if let start = viewModel.startPoint, let end = viewModel.endPoint {
                        Text("\(start.terminalSection) → \(end.terminalSection)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                // Mock distance/time
                VStack(alignment: .trailing) {
                    Text("\(Int.random(in: 3...15)) min")
                        .font(.title3)
                        .fontWeight(.semibold)
                    Text("\(Int.random(in: 100...800))m")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            // Turn-by-turn preview
            HStack(spacing: 8) {
                Image(systemName: "arrow.up")
                    .foregroundColor(.blue)
                    .frame(width: 20)
                Text("Head to main corridor")
                    .font(.caption)
                Spacer()
            }
            
            HStack(spacing: 8) {
                Image(systemName: "arrow.turn.right.up")
                    .foregroundColor(.blue)
                    .frame(width: 20)
                Text("Turn right at security")
                    .font(.caption)
                Spacer()
            }
        }
        .padding()
        .background(.regularMaterial)
        .cornerRadius(16)
    }
} 