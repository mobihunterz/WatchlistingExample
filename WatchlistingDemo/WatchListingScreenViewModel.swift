//
//  WatchListingScreenViewModel.swift
//  TestMorganStanley-iOS
//
//  Created by Paresh Thakor on 25/11/25.
//

import Combine
import Foundation

@Observable
class WatchListingScreenViewModel {
    var list = [StockTicker]()
    var visibleItems = Set<Int>()
    var timer: AnyCancellable?
    
    init(list: [StockTicker] = [], visibleItems: Set<Int> = []) {
        self.list = list
        self.visibleItems = visibleItems
        self.timer = nil
    }
    
    func startTimer() {
        debugPrint(">>>>> Starting refresh")
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink(receiveValue: { _ in
                self.updateValues()
            })
    }
    
    func endTimer() {
        debugPrint(">>>>> Ending refresh")
        timer?.cancel()
        timer = nil
    }
    
    func toggleListItem(_ index: Int) {
        updateListItem(index, isVisible: !(visibleItems.contains(index)))
    }
    
    func updateListItem(_ index: Int, isVisible: Bool) {
        guard isVisible else {
            debugPrint("Removing - ", index)
            visibleItems.remove(index)
            return
        }
        
        debugPrint("Showing - ", index)
        visibleItems.insert(index)
    }
    
    func updateValues() {
        self.visibleItems.forEach { index in
            let item = self.list[index]
            item.updateValue(item.value + 0.1)
        }
    }
    
    func fetchValues() {
        var newList = [StockTicker]()
        for _ in 0...49 {
            newList.append(StockTicker(value: 0.0))
        }
        
        self.list = newList
        startTimer()
    }
}
