//
//  SignIn.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

struct SignInScreen : View {
    @State private var emailText : String = ""
    @State private var passwordText : String = ""
    @State private var isShowAlert : Bool = false
    @State private var strMessage : String = ""
    
    @EnvironmentObject private var routeSetting:RouteSettings
    
    
    var body: some View {
        VStack{
            VStack(){
                Text("SignIn")
                    .font(.system(size: 30))
                    .bold()
                    .padding(.top,20)

                HStack {
                    Text("Email")
                    TextField("Enter Email",text: $emailText)
                        .padding(.leading,25)
                        .textFieldStyle(.roundedBorder)
                }
                .padding([.leading,.trailing],20)
                
                HStack {
                    Text("Password")
                    SecureField("Enter Password",text: $passwordText)
                        .textFieldStyle(.roundedBorder)
                }
                .padding([.leading,.trailing],20)
                
                HStack{
                    Button {
                        if emailText.isEmpty{
                            strMessage = "Enter Email Address."
                            isShowAlert = true
                        }else if passwordText.isEmpty{
                            strMessage = "Enter Password"
                            isShowAlert = true
                        }else {
                            isShowAlert = false
                            routeSetting.changeRoute(route: .withLogin(.product))
                        }
                       
                    } label: {
                        Text("OK")
                    }
                    Button {
                        emailText = ""
                        passwordText = ""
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
            .alert(strMessage, isPresented: $isShowAlert) {
                Button("OK", role: .cancel) { }
            }
        }
    }
}

#Preview {
    NavigationStack{
//        SignInScreen(routeSetting: RouteSettings(route: .withOutLogin(.signIn)))
        SignInScreen()

    }
}
