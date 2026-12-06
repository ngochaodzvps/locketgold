import SwiftUI

struct ContentView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @StateObject private var notifications = NotificationManager()
    @State private var isSidebarOpen = false

    var body: some View {
        ZStack(alignment: .leading) {
            HomeView(
                isDarkMode: $isDarkMode,
                openSidebar: { withAnimation(.spring(response: 0.38, dampingFraction: 0.86)) { isSidebarOpen = true } },
                notifications: notifications
            )
            .disabled(isSidebarOpen)

            if isSidebarOpen {
                Color.black.opacity(0.42)
                    .ignoresSafeArea()
                    .onTapGesture { closeSidebar() }
                    .transition(.opacity)

                SidebarView(
                    isDarkMode: $isDarkMode,
                    close: closeSidebar
                )
                .frame(width: min(UIScreen.main.bounds.width * 0.82, 330))
                .transition(.move(edge: .leading))
                .zIndex(2)
            }

            VStack {
                Spacer()
                if let toast = notifications.currentToast {
                    ToastView(toast: toast)
                        .padding(.horizontal, 18)
                        .padding(.bottom, 18)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .zIndex(3)
        }
        .environmentObject(notifications)
        .animation(.easeInOut(duration: 0.22), value: notifications.currentToast?.id)
    }

    private func closeSidebar() {
        withAnimation(.spring(response: 0.38, dampingFraction: 0.9)) {
            isSidebarOpen = false
        }
    }
}
