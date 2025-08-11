//
//  Untitled.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import SwiftUI

struct GradientView: View {
    let title: String
    let subtitles: [String]
    let gradientColors: [Color]
    let alignment:Alignment

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: gradientColors),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)

            VStack(alignment: .center, spacing: 8) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: alignment)
            
            ForEach(Array(subtitles.enumerated()), id: \.offset) { _, subtitle in
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
                    .frame(maxWidth: .infinity, alignment: alignment)
            }
             }
            .padding()
        }
        .frame(maxWidth: .infinity, minHeight: 60)
    }
}
