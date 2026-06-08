import SwiftUI

struct ContentView: View {
    // This creates the single instance of our logic controller class
    @StateObject private var viewModel = LoginViewModel()
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color.white.ignoresSafeArea()
            
            // Read state from ViewModel to show the current screen layout view
            switch viewModel.currentScreen {
            case .emailScreen:
                IdentifierInputView(viewModel: viewModel)
            case .passwordScreen:
                PasswordInputView(viewModel: viewModel)
            }
            
            // The solid orange bar stuck at the bottom edge boundary
            Color(hex: "F38221")
                .frame(height: 12)
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    ContentView()
}
