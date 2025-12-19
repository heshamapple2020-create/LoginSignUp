
import SwiftUI

struct inputView: View {
    let placeholder: String
    var isSecureField: Bool = false
    @Binding var text: String
    var body: some View {
        VStack(spacing: 12) {
            if isSecureField {
                SecureField(placeholder, text: $text)
            }else{
                TextField(placeholder, text: $text)
            }
            Divider()
        }
    }
}

#Preview {
    inputView(placeholder: "Email or Phone Number", text: .constant(""))
}
