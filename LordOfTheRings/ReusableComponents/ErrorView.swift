//
//  ErrorView.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.
//

import SwiftUI
import Combine

struct ErrorView: View {
    let errorMessage: String
    @Binding var showError: Bool

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "exclamationmark.triangle.fill")
                .resizable()
                .frame(width: 60, height: 60)
                .foregroundColor(.red)
            Text("Error")
                .font(.title)
                .fontWeight(.bold)
            Text(errorMessage)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            Button(action: {
                showError = false
            }) {
                Text("Dismiss")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(errorDismissButtonColor)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(radius: 10)
        .padding()
    }
}

#Preview {
    ErrorView(errorMessage: "Error", showError: .constant(true))
}
