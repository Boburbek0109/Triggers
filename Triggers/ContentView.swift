//
//  ContentView.swift
//  Triggers
//
//  Created by Bobur Sobirjanov on 10/31/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showPopup = true
    @GestureState private var popupOffset = CGSize.zero
    
    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                Text("Triggers").font(.largeTitle)
                Text("Show Popup").foregroundStyle(.gray)
                
                Spacer()
                
                Button("Show Popup") {
                    //
                    showPopup = true
                }
            }
            .font(.title)
            .blur(radius: showPopup ? 2 : 0)
            
            if showPopup {
                ZStack{
                    Color.black
                        .opacity(0.4)
                        .ignoresSafeArea(.all)
                    
                        .onTapGesture { showPopup = false }
                    
                    VStack(spacing: 20) {
                        Text("Drag group off the screen")
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.yellow)
                        
                        Spacer()
                        
                        Text("You can also tap outside of the popup to close it")
                        
                        Spacer()
                        
                        Button("Or  Tap this button to close"){
                            //
                            showPopup = false
                        }
                        .padding(.bottom)
                    }
                    .frame(height: 300)
                    .background(Color.white)
                    .cornerRadius(20)
                    .shadow(radius: 20)
                    .padding(.horizontal, 25)
                    .offset(popupOffset)
                    .gesture(
                        DragGesture(minimumDistance: 100)
                            .updating($popupOffset, body: { ( value, popupOffset, transaction) in
                                popupOffset = value.translation
                            })
                            .onEnded({ value in
                                showPopup = false
                            }))
                }
                .animation(.default, value: showPopup)
            }
        }
        .animation(.easeIn, value: showPopup)
    }
}

#Preview {
    ContentView()
}
