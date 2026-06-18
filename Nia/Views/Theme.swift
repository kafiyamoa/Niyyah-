import SwiftUI

enum NiaTheme {
    static let cream = Color(red: 1.00, green: 0.96, blue: 0.90)
    static let blush = Color(red: 1.00, green: 0.84, blue: 0.86)
    static let peach = Color(red: 1.00, green: 0.76, blue: 0.66)
    static let rose = Color(red: 0.72, green: 0.34, blue: 0.42)
    static let cocoa = Color(red: 0.34, green: 0.22, blue: 0.20)
    static let card = Color.white.opacity(0.72)
}

struct SoftBackground: View {
    var body: some View {
        LinearGradient(
            colors: [NiaTheme.cream, NiaTheme.blush.opacity(0.55), NiaTheme.peach.opacity(0.35)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}

struct NiaCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(22)
            .background(NiaTheme.card)
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            .shadow(color: NiaTheme.rose.opacity(0.12), radius: 18, x: 0, y: 10)
    }
}

struct PrimaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .foregroundStyle(.white)
                .background(NiaTheme.rose)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

struct SecondaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .foregroundStyle(NiaTheme.rose)
                .background(NiaTheme.blush.opacity(0.5))
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}
