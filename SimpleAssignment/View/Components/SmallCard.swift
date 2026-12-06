//
//  SmallCard.swift
//  SimpleAssignment
//
//  Created by Varun Sharma on 06/12/26.
//

import SwiftUI

struct SmallCard: View {
    var vehicleName: String = "Vehicle Name"
    var vehicleModel: String = "Model"
    var batteryPercentage: String = "Battery"
    var currentRange: String = "CR"

    var vehicleNameValue: String = "Vehicle Name"
    var vehicleModelValue: String = "Model"
    var batteryPercentageValue: String = "Battery"
    var currentRangeValue: String = "CRV"

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
               
                Text(vehicleName)
                Spacer()
                Text(vehicleNameValue)
                    .fontWeight(.semibold)
            }

            HStack {
                Text(vehicleModel)
                    .font(.system(size: 24))
                Spacer()
                Text(vehicleModelValue)
                    .font(.system(size: 24, weight: .medium))
            }

            HStack {
                Text(batteryPercentage)
                Spacer()
                Text(batteryPercentageValue)
            }

            HStack {
                Text(currentRange)
                Spacer()
                Text(currentRangeValue)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity)
        .contentShape(RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
        }
    }
}

#Preview {
    SmallCard()
        .padding()
}
