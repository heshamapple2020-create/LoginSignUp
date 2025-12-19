

import SwiftUI

struct CreateAccountView: View {
    @State private var email: String = ""
    @State private var fullName: String = ""
    @State private var Password: String = ""
    @State private var confirmPassword: String = ""
    var body: some View {
        VStack(spacing: 16){
            Text("Please complete all information to create an account.")
                .font(.headline)
                .fontWeight(.medium)
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
                .padding(.vertical)
            
            inputView(placeholder: "Email or Phone number", text: $email)
            inputView(placeholder: "Full Name", text: $fullName)
            inputView(placeholder: "Password", isSecureField: true, text: $Password)
            
            
            ZStack(alignment: .trailing) {
                inputView(placeholder: "Confirm Your password", isSecureField: true, text: $confirmPassword)
                
                Spacer()
                
                if !Password.isEmpty &&
                    !confirmPassword .isEmpty {
                    Image(systemName: "\(isValidPassword ? "checkmark" : "xmark").circle.fill")
                        .imageScale(.large)
                        .fontWeight(.bold)
                        .foregroundStyle(isValidPassword ?
                                         Color(.systemGreen):
                                            Color(.systemRed))
                }
            }
            
            Spacer()
            
            Button{
                
            }label: {
                Text("Create Account")
            }
            .buttonStyle(CapsuleButtonStyle())
        }
        .navigationTitle("Set up your account")
        .toolbarRole(.editor)
        .padding()
    }
    var isValidPassword: Bool {
        confirmPassword == Password
    }
}

#Preview {
    CreateAccountView()
}
