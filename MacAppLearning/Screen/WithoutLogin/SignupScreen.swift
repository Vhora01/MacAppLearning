//
//  SignupScreen.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

struct SignupScreen : View {
    @State private var emailText : String = ""
    @State private var passwordText : String = ""
    @State private var confirmPasswordText : String = ""

    var body: some View {
        VStack{
            VStack(){
                Text("Signup")
                    .font(.system(size: 30))
                    .bold()
                    .padding(.top,20)

                HStack {
                    Text("Email")
                    TextField("Enter Email",text: $emailText)
                        .padding(.leading,75)
                        .textFieldStyle(.roundedBorder)
                }
                .padding([.leading,.trailing],20)
                
                HStack {
                    Text("Password")
                    SecureField("Enter Password",text: $passwordText)
                        .textFieldStyle(.roundedBorder)
                        .padding(.leading,50)
                }
                .padding([.leading,.trailing],20)
                
                HStack {
                    Text("confirm Password")
                    SecureField("Enter Password",text: $confirmPasswordText)
                        .textFieldStyle(.roundedBorder)
                    
                }
                .padding([.leading,.trailing],20)
                
                HStack{
                    Button {
                        
                    } label: {
                        Text("OK")
                    }
                    Button {
                        emailText = ""
                        passwordText = ""
                        confirmPasswordText = ""
                    } label: {
                        Text("Cancel")
                    }
                }.padding([.top,.bottom])
            }
            .frame(width: 300)
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(.gray, lineWidth: 2)
                    .shadow(color:.black.opacity(0.4),radius: 10,x: 5,y: 5)
            }
            .padding()
        }
    }
}

#Preview {
    NavigationStack{
        SignupScreen()
    }
}
