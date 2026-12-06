//
//  LargeCard.swift
//  SimpleAssignment
//
//  Created by Varun Sharma on 06/12/26.
//

import SwiftUI

struct LargeCard: View {
    
    // Header & Status
    var vehicleName: String = "My EV"
    var model: String = "Model 3"
    var isConnected: Bool = true
    
    // Core Metrics
    var batteryPercentage: Int = 82
    var estimatedRange: String = "410 km"
    var currentSpeed: String = "64 km/h"
    var odometer: String = "14,250 km"
    
    // Footer
    var lastUpdated: String = "2m ago"
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            // Top Row: Vehicle Name, Model & Connectivity
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(vehicleName)
                        .font(.headline)
                    Text(model)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                // Connectivity Badge
                HStack(spacing: 4) {
                    Circle()
                        .fill(isConnected ? Color.green : Color.red)
                        .frame(width: 8, height: 8)
                    Text(isConnected ? "Online" : "Offline")
                        .font(.caption2)
                        .fontWeight(.medium)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color(.systemGray6))
                .clipShape(Capsule())
            }
            
            Divider()
            
            // Middle Grid: 4 Key Metrics
            VStack(spacing: 10) {
                HStack {
                    metricItem(title: "Battery", value: "\(batteryPercentage)%", icon: "battery.75")
                    Spacer()
                    metricItem(title: "Est. Range", value: estimatedRange, icon: "road.lanes", alignment: .trailing)
                }
                
                HStack {
                    metricItem(title: "Speed", value: currentSpeed, icon: "speedometer")
                    Spacer()
                    metricItem(title: "Odometer", value: odometer, icon: "gauge.with.dots.needle.bottom.50percent", alignment: .trailing)
                }
            }
            
            Divider()
            
            // Bottom Row: Last Updated Timestamp
            HStack {
                Spacer()
                Image(systemName: "clock")
                    .font(.caption2)
                Text("Updated \(lastUpdated)")
                    .font(.caption2)
            }
            .foregroundStyle(.secondary)
        }
        .padding(16)
        .frame(maxWidth: 320)
        .background(Color(.systemBackground))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
        }
    }
    
    // Reusable helper for clean alignment
    @ViewBuilder
    private func metricItem(title: String, value: String, icon: String, alignment: HorizontalAlignment = .leading) -> some View {
        VStack(alignment: alignment, spacing: 2) {
            Label(title, systemImage: icon)
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Text(value)
                .font(.system(.body, design: .rounded, weight: .semibold))
        }
    }
}

#Preview {
    LargeCard()
        .padding()
}
