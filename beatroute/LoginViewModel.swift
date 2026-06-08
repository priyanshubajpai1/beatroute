import SwiftUI
import Combine

// The ViewModel handles the logic and holds the "state" (memory) of the app
class LoginViewModel: ObservableObject {
    
    // 1. Storage: These variables update the screen automatically when they change
    @Published var identifier: String = ""
    @Published var password: String = ""
    @Published var isPasswordVisible: Bool = false
    @Published var currentScreen: ActiveScreen = .emailScreen
    
    // An enum is just a checklist of the screens we have
    enum ActiveScreen {
        case emailScreen
        case passwordScreen
    }
    
    // 2. Logic: Move from Email screen to Password screen
    func goToNextScreen() {
        if !identifier.isEmpty {
            currentScreen = .passwordScreen
        }
    }
    
    // 3. Logic: Go back to Email screen
    func goBack() {
        currentScreen = .emailScreen
    }
    
    // 4. Logic: What happens when they click "Log In"
    func performLogin() {
        print("Logging in with: \(identifier)")
    }
}
