//
//  LordOfTheRingsApp.swift
//  LordOfTheRings
//
//  Created by Harsh on 07/08/25.
//

import SwiftUI

@main
struct LordOfTheRingsApp: App {
    var body: some Scene {
        WindowGroup {
            // Injecting the Mock Services instead of the actual services WebServices()
            MoviesListView(viewModel: MoviesViewModel(webService: MockWebService()))
        }
    }
}
