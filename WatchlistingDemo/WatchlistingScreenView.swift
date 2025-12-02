//
//  WatchlistingScreenView.swift
//  WatchlistingDemo
//
//  Created by Paresh Thakor on 01/12/25.
//

import SwiftUI

struct WatchlistingScreenView: View {
    @State var viewModel: WatchListingScreenViewModel
    @Environment(\.scenePhase) var scenePhase

    var body: some View {
        return VStack {
            Text("Available Data => ")
            listingView
        }
        .background(Color.random)
        .task {
            viewModel.fetchValues()
        }
        .onChange(of: scenePhase) {
            if scenePhase == .background {
                viewModel.endTimer()
            } else if scenePhase == .active {
                viewModel.startTimer()
            }
        }
    }
}

private extension WatchlistingScreenView {
    var listingView: some View {
        List {
            ForEach(viewModel.list.indices, id: \.self) { index in
                WatchlistItemView(data: $viewModel.list[index])
                    .background(Color.random)
                    .onAppear {
                        viewModel.updateListItem(index, isVisible: true)
                    }
                    .onDisappear {
                        viewModel.updateListItem(index, isVisible: false)
                    }
                    .onTapGesture {
                        viewModel.toggleListItem(index)
                    }
            }
        }
    }
}
