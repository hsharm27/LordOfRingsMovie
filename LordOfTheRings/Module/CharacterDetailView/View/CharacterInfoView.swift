//
//  CharacterInfoView.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import SwiftUI

struct CharacterInfoView: View {
    let character: Characters

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(character.name)
                .font(.title)
                .bold()
            Text(character.gender?.isEmpty == false ? character.gender! : "NA")
                .font(.subheadline)
                .foregroundColor(.secondary)
            Text(character.birth?.isEmpty == false ? character.birth! : "NA")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}
