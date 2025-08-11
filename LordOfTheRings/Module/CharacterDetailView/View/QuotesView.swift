//
//  QuotesView.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import SwiftUI

struct QuotesView: View {
    let quotes: [Quotes]

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("quotes".localized)
                .font(.title2)
                .bold()
                .padding(.top, 5)
            LazyVStack(spacing: 15) {
                ForEach(quotes) { quote in
                    Text(quote.dialog)
                        .italic()
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(quotesViewBackgroundColor)
                        .cornerRadius(8)
                }
            }
        }
    }
}
