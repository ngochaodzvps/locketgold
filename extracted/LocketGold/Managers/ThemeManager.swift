import SwiftUI

final class ThemeManager: ObservableObject {
    @AppStorage("isDarkMode") var isDarkMode = false

    func toggle() {
        withAnimation(.easeInOut(duration: 0.25)) {
            isDarkMode.toggle()
        }
    }
}
