//
//  VehicleDetailView.swift
//  SimpleAssignment
//
//  Created by Varun Sharma on 06/12/26.
//

import SwiftUI

struct VehicleDetailView: View {
    let vehicle: Vehicle

    var body: some View {
        ScrollView {
            LargeCard(
                vehicleName: vehicle.name,
                model: vehicle.model,
                isConnected: vehicle.isConnected,
                batteryPercentage: vehicle.battery,
                estimatedRange: vehicle.formattedRange,
                currentSpeed: vehicle.formattedSpeed,
                odometer: vehicle.formattedOdometer,
                lastUpdated: vehicle.formattedLastUpdated
            )
            .frame(maxWidth: .infinity)
            .padding()
        }
        .navigationTitle(vehicle.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}


