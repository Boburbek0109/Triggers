//
//  understanding.swift
//  Triggers
//
//  Created by Bobur Sobirjanov on 11/4/25.
//

import SwiftUI

struct understanding: View {
    @State private var showView = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Check")
            Button("Show"){
                showView.toggle()
            }
            
            if showView {
                HStack {
                    Image(systemName: "hand.raised")
                    Text("hello")
                }
            }
        }
        .animation(.default, value: showView)
    }
}


#Preview{
    understanding()
}
