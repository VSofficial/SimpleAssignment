//
//  Vehicle.swift
//  SimpleAssignment
//
//  Created by Varun Sharma on 06/12/26.
//


import Foundation

struct Vehicle: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let model: String
    let battery: Int
    let range: Int
    let speed: Int
    let odometer: Int
    let status: VehicleStatus
    let lastUpdated: Date 
}

enum VehicleStatus: String, Codable {
    case online = "ONLINE"
    case offline = "OFFLINE"
    case unknown
    
}
