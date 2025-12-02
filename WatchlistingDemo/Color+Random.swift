//
//  Color+Random.swift
//  WatchlistingDemo
//
//  Created by Paresh Thakor on 01/12/25.
//

import SwiftUI

extension Color {
    static var random: Color {
        let red = CGFloat.random(in: 0...1)
        let green = CGFloat.random(in: 0...1)
        let blue = CGFloat.random(in: 0...1)
        return Color(red: red, green: green, blue: blue)
    }
}
