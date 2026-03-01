//
//  SignUp.swift
//  EMR
//
//  Created by apple on 24/02/26.
//

import Foundation
import SwiftUI

struct SignUp: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showAlert: Bool = false
    
    var body: some View {
        
        ZStack{
            Image("tmhenter12")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .blur(radius:1)
//                .padding()
            
            VStack(spacing: 20) {
                
                Text("sign-Up")
                    .font(.title.bold())
                    .foregroundColor(.black)
                    .shadow(color: .gray.opacity(1), radius: -1, x: 5, y: 5)
                
                Spacer().frame(height: 10)
                
                InputView(
                    placeholder: "Enter email or phone",
                    text: $email
                    
                )
                
                InputView(
                    placeholder: "Enter case number ",
                    text: $email
                    
                )
                InputView(
                    placeholder: "Enter password",
                    isSecurefiled: true,
                    text: $password
                )
                
                InputView(
                    placeholder: "Confiorm password",
                    isSecurefiled: true,
                    text: $password
                )
                
//                Button(action:{
//                    print("forget password?")
//                }){
//                    Text("Forget Password?")
//                        .foregroundStyle(Color.black.opacity(0.6))
//                        .shadow(color: .gray.opacity(1), radius: -1, x: 5, y: 5)
//                        .fontWeight(.medium)
//                        .padding(.leading,190)
//                }
                
                
                Button(action: {
                    print("Login tapped")
                }) {
                    Text("SignUp")
//                        .padding()
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity,maxHeight: 30)
                        .padding()
                        .background(Color.gray.opacity(0.5))
                        .cornerRadius(10)
                }
                .padding()
                
                NavigationLink{
                }label:{
        
                    HStack{
                        Text("already have a account?")
                            .foregroundStyle(.black.opacity(0.5))
                        Text("Login")
                            .foregroundStyle(.black.opacity(0.8))
                            .shadow(color: .gray.opacity(0.6), radius: -1, x: 5, y: 5)
                            .fontWeight(.medium)
//                            .padding(.leading,80)
                    }
                    
                }
//                .padding(.leading,80)
            }
            .padding(25)
            .frame(width: 380, height: 600)
            .background(.ultraThinMaterial)    // This is your UIView
            .cornerRadius(20)
            .shadow(radius: 20)
            .padding(.horizontal,25)
        }
    }
}

#Preview {
    SignUp()
}
