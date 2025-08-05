//
//  FloorPickerView.swift
//  Nav_Logan
//
//  Created by Jerry Jung on 8/4/25.
//

import SwiftUI

// MARK: - Floor Picker
struct FloorPickerView: View {
    @Binding var selectedFloor: Int
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List {
                ForEach(1...2, id: \.self) { floor in
                    HStack {
                        Text("Floor \(floor)")
                        Spacer()
                        if floor == selectedFloor {
                            Image(systemName: "checkmark")
                                .foregroundColor(.blue)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        selectedFloor = floor
                        dismiss()
                    }
                }
            }
            .navigationTitle("Select Floor")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
} 