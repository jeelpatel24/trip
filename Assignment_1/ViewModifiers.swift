import SwiftUI

struct TitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title2)
            .fontWeight(.semibold)
            .foregroundColor(.primary)
            .underline()
            .padding(.vertical, 8)
    }
}

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.vertical)
            .background(Color(.systemGroupedBackground))
            .overlay(
                Rectangle().stroke(Color.gray.opacity(0.5), lineWidth: 1)
            )
    }
}
