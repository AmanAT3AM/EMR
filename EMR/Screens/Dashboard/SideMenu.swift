//
//  SideMenu.swift
//  EMR
//
//  Created by apple on 25/02/26.
//

import SwiftUI

struct SideMenuView: View {
    
    @Binding var showMenu: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 25) {
            
            // MARK: - Logo Section
            VStack(alignment: .leading, spacing: 10) {
                Image("tmh") // Your logo asset
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                
                Text("EMR System")
                    .font(.headline)
                    .fontWeight(.bold)
            }
            .padding(.top,60)
            .padding(.bottom, 20)
            
            Divider()
            
            // Menu Items
            menuItem(icon: "house.fill", title: "Home")
            menuItem(icon: "calendar", title: "Appointments")
            menuItem(icon: "doc.text.fill", title: "Reports")
            menuItem(icon: "creditcard.fill", title: "Payment History")
            menuItem(icon: "cross.case.fill", title: "Prescriptions")
            menuItem(icon: "doc.plaintext", title: "Discharge Details")
            menuItem(icon: "phone.fill", title: "Contact Us")
            
            Spacer()
            
            Divider()
            
            // Logout
            Button {
                print("Logout tapped")
            } label: {
                HStack(spacing: 15) {
                    Image(systemName: "arrow.backward.circle.fill")
                    Text("Logout")
                }
                .foregroundColor(.red)
                .font(.system(size: 16, weight: .medium))
            }
            .padding(.bottom, 30)
        }
        .padding(.trailing,)
        .frame(maxWidth: 270, alignment: .leading)
        .background(Color.white)
        .ignoresSafeArea()
    }
}

//  Reusable Menu Item
extension SideMenuView {
    
    func menuItem(icon: String, title: String) -> some View {
        Button {
            print("\(title) tapped")
            withAnimation {
                showMenu = false
            }
        } label: {
            HStack(spacing: 25) {
                Image(systemName: icon)
                    .frame(width: 22)
                
                Text(title)
                    .font(.system(size: 20, weight: .medium))
            }
            .foregroundColor(.black)
        }
    }
}

#Preview {
    SideMenuView(showMenu: .constant(true))
}
