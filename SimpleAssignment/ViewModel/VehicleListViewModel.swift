//
//  VehicleListViewModel.swift
//  SimpleAssignment
//
//  Created by Varun Sharma on 06/12/26.
//

import Foundation
import Combine

enum VehicleDecodeError: Error {
    case fileNotFound(String)
}

@MainActor
final class VehicleListViewModel: ObservableObject {
    @Published var vehicles: [Vehicle] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    func loadVehicles(fromResource fileName: String = "vehicleData", fileExtension: String = "json") {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            guard let url = Bundle.main.url(forResource: fileName, withExtension: fileExtension) else {
                throw VehicleDecodeError.fileNotFound("\(fileName).\(fileExtension)")
            }

            let data = try Data(contentsOf: url)

            let decoder = JSONDecoder()
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
            decoder.dateDecodingStrategy = .formatted(formatter)

            vehicles = try decoder.decode([Vehicle].self, from: data)
        } catch {
            errorMessage = "Could not load vehicles: \(error.localizedDescription)"
        }
    }
}
