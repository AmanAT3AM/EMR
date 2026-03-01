//
//  Headerswift.swift
//  EMR
//
//  Created by apple on 25/02/26.
//
import SwiftUI

struct HeaderView: View {
    
    @Binding var showMenu: Bool
    var title: String
    
    var body: some View {
        HStack {
            
            // Left: Hamburger Menu
            Button {
                withAnimation {
                    showMenu.toggle()
                }
            } label: {
                Image(systemName: "line.3.horizontal")
                    .font(.title3)
                    .foregroundColor(.white)
                    .padding(.leading, 13)
                    
            }
            
            Spacer()
            
            // Center: Title
            Text("Electronic Medical Record (EMR)")
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundStyle(Color.white)
            
            Spacer()
            
            // Right: Notification
            Button {
                print("Notification tapped")
            } label: {
                Image(systemName: "bell")
                    .font(.title3)
                    .foregroundColor(.white)
                    .padding(10)
                    .padding(.trailing, 13)
                
                
            }
        }
        .background(
            LinearGradient(
                colors: [
                    Color(hex: "#d32f2f"),
                    Color(hex: "#1976d2")
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
    }
}
#Preview {
    HeaderView(showMenu: .constant(false), title: "Dashboard")
}
