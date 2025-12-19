
import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var Password = ""
    var body: some View {
        NavigationStack {
            ScrollView{
                VStack(spacing: 16){
                    
                    //logo
                    logo
                    
                    //title
                    titleView
                    Spacer()
                        .frame(height: 12)
                    
                    //textFields
                    inputView(placeholder: "Email or Phone Number", text: $email)
                    inputView(placeholder: "Password", isSecureField: true, text: $Password)
                    
                    //forgot button
                    foregotButton
                    
                    // login button
                    loginButton
                    Spacer()
                    
                    // button view
                    buttonView
                }
            }
            .ignoresSafeArea()
            .padding(.horizontal)
            .padding(.vertical,8)
        }
    }
    
    private var logo : some View{
        Image("Image")
            .resizable()
            .scaledToFit()
    }
    
    private var titleView : some View{
        Text("Let's Connect with US!")
            .font(.title2)
            .fontWeight(.semibold)
    }
    
    private var foregotButton : some View{
        HStack{
            Spacer()
            Button{
                
            }label: {
                Text("forgot Passwod?")
                    .foregroundStyle(.gray)
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            
        }
    }
    
    private var loginButton : some View{
        Button{
            
        }label: {
            Text("Login")
            
        }
        .buttonStyle(CapsuleButtonStyle())
    }
    
    private var line : some View {
        VStack{
            Divider()
                .frame(height: 1)
        }
    }
    
    private var buttonView : some View {
        VStack(spacing: 16){
            lineorView
            appleBuuton
            googleButton
            footerView
        }
    }
    
    private var lineorView : some View {
        HStack(spacing: 16){
            line
            Text("or")
                .fontWeight(.semibold)
            line
        }
        .foregroundStyle(.gray)
    }
    private var appleBuuton : some View {
        Button{
            
        }label: {
            Label("Sign up with Apple" , systemImage: "apple.logo")
        }
        .buttonStyle(CapsuleButtonStyle(bgColor: .black))
        
    }
    private var googleButton : some View {
        Button{
            
        }label: {
            HStack{
                Image("Image 1")
                    .resizable()
                    .frame(width: 15,height: 15)
                Text("Sign up with Google")
            }
        }
        .buttonStyle(CapsuleButtonStyle(
            bgColor: .clear,
            textColor: .black,
            hasBorder: true
            
        ))
    }
    private var footerView : some View {
        NavigationLink{
            CreateAccountView()
        }label: {
            HStack{
                Text("Don't have an account?")
                    .foregroundStyle(.black)
                Text("Sign UP")
                    .foregroundStyle(.teal)
            }
            .fontWeight(.medium)
        }
    }
}

#Preview {
    LoginView()
}
