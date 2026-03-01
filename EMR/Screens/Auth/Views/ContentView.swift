//
//  ContentView.swift
//  EMR
//
//  Created by apple on 12/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var navigate = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                // Main Content
                VStack {
                    
                    Image("tmh")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 250, height: 250)
                    
                    Text("Welcome To EMR")
                        .font(.system(size: 26, weight: .bold))
                        .padding(.top, 8)
                }
                
                // Bottom Button
                VStack {
                    Spacer()
                    
                    Button {
                        navigate = true
                    } label: {
                        Text("Continue")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.8))
                            .cornerRadius(12)
                            .padding(.horizontal, 40)
                    }
                    .padding(.bottom, 40)
                }
            }
            .navigationDestination(isPresented: $navigate) {
                LoginView()
            }
        }
    }
}

#Preview {
    ContentView()
}
