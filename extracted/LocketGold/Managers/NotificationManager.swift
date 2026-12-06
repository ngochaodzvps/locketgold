import SwiftUI

enum ToastStyle {
    case success, error, loading, info
}

struct AppToast: Identifiable {
    let id = UUID()
    let message: String
    let style: ToastStyle
}

final class NotificationManager: ObservableObject {
    @Published var currentToast: AppToast?
    private var dismissWorkItem: DispatchWorkItem?

    func show(_ message: String, style: ToastStyle, duration: TimeInterval = 2.4) {
        dismissWorkItem?.cancel()
        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
            currentToast = AppToast(message: message, style: style)
        }
        guard style != .loading else { return }
        let item = DispatchWorkItem { [weak self] in
            withAnimation(.easeOut(duration: 0.25)) { self?.currentToast = nil }
        }
        dismissWorkItem = item
        DispatchQueue.main.asyncAfter(deadline: .now() + duration, execute: item)
    }
}
