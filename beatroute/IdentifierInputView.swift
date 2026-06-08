import SwiftUI

struct IdentifierInputView: View {
    // We connect this view to our ViewModel brain
    @ObservedObject var viewModel: LoginViewModel
    
    var body: some View {
        VStack {
            Spacer().frame(height: 60)
            
            BeatRouteLogo()
            
            Spacer()
            
            VStack(alignment: .center, spacing: 18) {
                Text("Enter your Email/Mobile Number")
                    .font(.system(size: 21, weight: .semibold))
                    .foregroundColor(Color(hex: "2D2D2D"))
                
                // Text Field Input Container
                HStack(spacing: 12) {
                    Image(systemName: "person")
                        .foregroundColor(.gray)
                    
                    // The '$' link tells SwiftUI to store what the user types directly into the ViewModel
                    TextField("Enter here", text: $viewModel.identifier)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 8).stroke(Color(hex: "CCCCCC"), lineWidth: 1.5))
                .padding(.horizontal, 24)
                
                // Proceed Button
                Button(action: {
                    withAnimation { viewModel.goToNextScreen() }
                }) {
                    Text("Proceed")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity).frame(height: 54)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(viewModel.identifier.isEmpty ? Color(hex: "BCBCBC") : Color(hex: "F38221"))
                        )
                }
                .disabled(viewModel.identifier.isEmpty)
                .padding(.horizontal, 24)
            }
            
            Spacer()
            
            // Footer Info
            VStack(spacing: 6) {
                Text("Need Help?").font(.system(size: 16, weight: .medium)).foregroundColor(Color(hex: "555555"))
                Text("9.4.0.0.32").font(.system(size: 14)).foregroundColor(.gray)
            }
            .padding(.bottom, 30)
        }
    }
}
