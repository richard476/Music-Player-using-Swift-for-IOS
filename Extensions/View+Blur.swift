import SwiftUI
import UIKit

// MARK: - UIKit Blur View for SwiftUI
struct BlurView: UIViewRepresentable {
    let style: UIBlurEffect.Style

    func makeUIView(context: Context) -> UIVisualEffectView {
        let view = UIVisualEffectView(effect: UIBlurEffect(style: style))
        return view
    }

    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        // No updates needed
    }
}

// MARK: - View Extension for Custom Blur
extension View {
    /// Apply a rounded blur background like Apple Music
    func backgroundBlur(radius: CGFloat = 20, opacity: Double = 0.3, style: UIBlurEffect.Style = .systemUltraThinMaterial) -> some View {
        self.background(
            BlurView(style: style)
                .opacity(opacity)
                .clipShape(RoundedRectangle(cornerRadius: radius))
        )
    }
}
