//
//  PokemonColorMapper.swift
//  QuizDemo
//
//  Created by 刘林飞 on 2026/6/30.
//

import SwiftUI

enum PokemonColorMapper {
    static func color(for name: String?) -> Color {
        switch name?.lowercased() {
        case "black":
            return Color(red: 0.2, green: 0.2, blue: 0.2)
        case "blue":
            return Color(red: 0.45, green: 0.65, blue: 0.95)
        case "brown":
            return Color(red: 0.65, green: 0.45, blue: 0.25)
        case "gray", "grey":
            return Color(red: 0.7, green: 0.7, blue: 0.7)
        case "green":
            return Color(red: 0.45, green: 0.8, blue: 0.45)
        case "pink":
            return Color(red: 0.95, green: 0.6, blue: 0.75)
        case "purple":
            return Color(red: 0.65, green: 0.45, blue: 0.85)
        case "red":
            return Color(red: 0.95, green: 0.45, blue: 0.45)
        case "white":
            return Color(red: 0.95, green: 0.95, blue: 0.95)
        case "yellow":
            return Color(red: 0.98, green: 0.9, blue: 0.45)
        default:
            return Color(.systemGray5)
        }
    }
}
