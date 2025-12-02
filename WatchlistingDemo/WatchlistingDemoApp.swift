//
//  WatchlistingDemoApp.swift
//  WatchlistingDemo
//
//  Created by Paresh Thakor on 01/12/25.
//

import SwiftUI

@main
struct WatchlistingDemoApp: App {
    var body: some Scene {
        WindowGroup {
            WatchlistingScreenView(viewModel: WatchListingScreenViewModel())
        }
    }
}
