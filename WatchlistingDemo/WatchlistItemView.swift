//
//  WatchlistItemView.swift
//  WatchlistingDemo
//
//  Created by Paresh Thakor on 01/12/25.
//
import SwiftUI

struct WatchlistItemView: View {
    @Binding var data: StockTicker
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Item => \(String(format: "%.1f", data.value))")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.random)
        .padding()
    }
}
