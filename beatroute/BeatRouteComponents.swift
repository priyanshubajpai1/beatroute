import SwiftUI

// This builds the custom logo layout block
struct BeatRouteLogo: View {
    var body: some View {
        HStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(hex: "F38221")) // Orange square
                    .frame(width: 24, height: 24)
                Text("S")
                    .font(.system(size: 14, weight: .black))
                    .foregroundColor(.white)
            }
            
            Text("BeatRoute")
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(Color(hex: "0086D6")) // Blue text
        }
    }
}

// This helper code allows us to use hex strings (like "F38221") for colors
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 1)
        }
        self.init(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255, opacity: Double(a) / 255)
    }
}
