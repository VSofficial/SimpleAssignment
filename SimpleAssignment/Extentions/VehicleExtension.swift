//
//  VehicleExtension.swift
//  SimpleAssignment
//
//  Created by Varun Sharma on 06/12/26.
//

import Foundation

extension Vehicle {
    var isConnected: Bool {
        status == .online
    }

    var formattedRange: String {
        "\(range) km"
    }

    var formattedSpeed: String {
        "\(speed) km/h"
    }

    var formattedOdometer: String {
        "\(odometer.formatted()) km"
    }

    var formattedLastUpdated: String {
        lastUpdated.formatted(.relative(presentation: .named))
    }
}
