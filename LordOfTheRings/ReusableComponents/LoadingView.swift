//
//  ShowLoader.swift
//  Lord of the Rings
//
//  Created by Harsh on 07/08/25.
//

import SwiftUI

struct LoadingView: View {
    var message: String = "loading".localized
    var tint: Color = .white
    var scale: CGFloat = 1.5
    var body: some View {
        ProgressView(message)
            .progressViewStyle(CircularProgressViewStyle(tint: tint))
            .scaleEffect(scale)
            .padding()
    }
}
