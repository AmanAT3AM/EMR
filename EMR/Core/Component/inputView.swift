//
//  inputView.swift
//  EMR
//
//  Created by apple on 23/02/26.
//

import SwiftUI

struct InputView: View {
    
    let placeholder: String
    var isSecurefiled : Bool = false
    @Binding var text: String
    
    var body: some View {
        VStack(spacing :12){
            if isSecurefiled {
                SecureField(placeholder, text: $text)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(0.4))
                    .cornerRadius(10)
                    .foregroundColor(.black)
                    .padding(.horizontal,10)

            }else{
                TextField(placeholder, text: $text)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(0.4))
                    .cornerRadius(10)
                    .foregroundColor(.black)
                    .padding(.horizontal,10)
            }
            
            Divider()
        }
    }
}

#Preview {
    InputView(placeholder: "Enter the email or phone", text:.constant("") )
    InputView(
        placeholder: "Enter Password",
        isSecurefiled: true,
        text: .constant("")
    )
}
