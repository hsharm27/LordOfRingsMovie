//
//  NavigationBackButtomCustomView.swift
//  Lord of the Rings
//
//  Created by Harsh on 06/08/25.
//

//

import SwiftUI

struct NavigationBarView: View {
    @Environment(\.dismiss) private var dismiss
    var title:String = ""
    var isBackHidden:Bool = false
    
    var body: some View {
        Text("")
    .navigationBarTitle(title, displayMode: .inline)
    .navigationBarBackButtonHidden(true)
        
        // Cutom Back button
        if !isBackHidden {
            Text("")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.blue)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationBarView()
}
