//
//  CharacterCardView.swift
//  LordOfTheRings
//
//  Created by User on 07/08/25.
//
import SwiftUI

// MARK: - Character Card View
struct CharacterCardView: View {
    let characterName: String
    let characterGender: String?
    let characterBirth: String?

    var body: some View {
        GradientView(
            title: characterName,
            subtitles: [
                characterGender ?? "Data Unavailable",
                characterBirth ?? "Data Unavailable"
            ],
            gradientColors: characterCardColor,
            alignment: .leading
        )
    }
}

#Preview {
    CharacterCardView(characterName: "John", characterGender: "Male", characterBirth: "1990")
}
