//
//  VehicleListView.swift
//  SimpleAssignment
//
//  Created by Varun Sharma on 06/12/26.
//

import SwiftUI

struct VehicleListView: View {
    @StateObject private var viewModel = VehicleListViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading vehicles...")
                } else if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 14) {
                            ForEach(viewModel.vehicles) { vehicle in
                                NavigationLink(value: vehicle) {
                                    SmallCard(
                                        vehicleName: "Vehicle",
                                        vehicleModel: "Model",
                                        batteryPercentage: "Battery",
                                        currentRange: "Range",
                                        vehicleNameValue: vehicle.name,
                                        vehicleModelValue: vehicle.model,
                                        batteryPercentageValue: "\(vehicle.battery)%",
                                        currentRangeValue: vehicle.formattedRange
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Vehicles")
            .navigationDestination(for: Vehicle.self) { vehicle in
                VehicleDetailView(vehicle: vehicle)
            }
            .onAppear {
                if viewModel.vehicles.isEmpty {
                    viewModel.loadVehicles()
                }
            }
            .refreshable {
                viewModel.loadVehicles()
            }
        }
    }
}


#Preview {
    VehicleListView()
}
