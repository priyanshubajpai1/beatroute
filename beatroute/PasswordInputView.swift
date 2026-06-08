import SwiftUI

struct PasswordInputView: View {
    @ObservedObject var viewModel: LoginViewModel
    
    var body: some View {
        VStack {
            // Header Back Row Button
            HStack {
                Button(action: {
                    withAnimation { viewModel.goBack() }
                }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.black)
                }
                Spacer()
            }
            .padding(.horizontal, 20).padding(.top, 10)
            
            BeatRouteLogo().padding(.top, 10)
            
            // Avatar Placeholder Setup
            ZStack {
                Circle().stroke(Color(hex: "E0E0E0"), lineWidth: 1).frame(width: 90, height: 90)
                VStack(spacing: 2) {
                    Image(systemName: "person.crop.circle.fill").resizable().frame(width: 28, height: 28).foregroundColor(.gray)
                    Text("Hi! Jatin Sm10").font(.system(size: 8)).foregroundColor(.gray)
                }
            }
            .padding(.top, 15)
            
            Text("Hi! vibhor").font(.system(size: 24, weight: .bold)).padding(.top, 4)
            Text("Complete your log in process").font(.system(size: 15)).foregroundColor(.gray)
            
            // Password Box with Hide/Show Visibility Eye
            ZStack(alignment: .trailing) {
                HStack(spacing: 12) {
                    Image(systemName: "lock").foregroundColor(.gray)
                    
                    if viewModel.isPasswordVisible {
                        TextField("Enter Password", text: $viewModel.password)
                    } else {
                        SecureField("Enter Password", text: $viewModel.password)
                    }
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 8).stroke(Color(hex: "CCCCCC"), lineWidth: 1.5))
                
                Button(action: { viewModel.isPasswordVisible.toggle() }) {
                    Image(systemName: viewModel.isPasswordVisible ? "eye" : "eye.slash").foregroundColor(.gray)
                }
                .padding(.trailing, 16)
            }
            .padding(.horizontal, 24).padding(.top, 20)
            
            // Login CTA Button
            Button(action: { viewModel.performLogin() }) {
                Text("Log In")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity).frame(height: 52)
                    .background(Color(hex: "F38221"))
                    .cornerRadius(8)
            }
            .padding(.horizontal, 24).padding(.top, 16)
            
            Button(action: {}) {
                Text("Forgot Password?").font(.system(size: 15, weight: .semibold)).foregroundColor(.black).underline()
            }.padding(.top, 16)
            
            // Other Login Options Row Divider
            HStack {
                Color.gray.opacity(0.3).frame(height: 1)
                Text("Other Login Options").font(.system(size: 13, weight: .medium)).foregroundColor(.gray).layoutPriority(1)
                Color.gray.opacity(0.3).frame(height: 1)
            }
            .padding(.horizontal, 24).padding(.vertical, 20)
            
            // SSO Alternate Buttons Configuration
            HStack(spacing: 16) {
                Button(action: {}) {
                    HStack(spacing: 8) { Image(systemName: "square.grid.2x2.fill"); Text("Microsoft") }
                    .font(.system(size: 15, weight: .bold)).foregroundColor(.white)
                    .frame(maxWidth: .infinity).frame(height: 48).background(Color(hex: "F38221")).cornerRadius(8)
                }
                
                Button(action: {}) {
                    HStack(spacing: 8) { Image(systemName: "envelope.text.fill"); Text("OTP") }
                    .font(.system(size: 15, weight: .bold)).foregroundColor(.white)
                    .frame(maxWidth: .infinity).frame(height: 48).background(Color(hex: "F38221")).cornerRadius(8)
                }
            }
            .padding(.horizontal, 24)
            Spacer()
        }
    }
}
