//
//  EmptyView.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import SwiftUI

struct EmptyView: View {
    let message: String?

    var body: some View {
            VStack(spacing: 16) {
                Image(systemName: "tray")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60)
                    .foregroundColor(.gray.opacity(0.7))
                Text(message ?? "No Data Available")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.gray)
                Text("Please check back later or try refreshing.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.systemGray6))
                    .shadow(color: .gray.opacity(0.2), radius: 8, x: 0, y: 4)
            )
            .padding()
        }
    }


#Preview {
    EmptyView(message: "Error")
}
