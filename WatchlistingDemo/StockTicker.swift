//
//  StockTicker.swift
//  WatchlistingDemo
//
//  Created by Paresh Thakor on 01/12/25.
//

import Foundation

@Observable
class StockTicker: Codable, Identifiable {
    let id: UUID
    private(set) var value: Double   // Updates data every few seconds
    
    init(value: Double) {
        self.id = UUID()
        self.value = value
    }
    
    func updateValue(_ newValue: Double) {
        value = newValue
    }
}
