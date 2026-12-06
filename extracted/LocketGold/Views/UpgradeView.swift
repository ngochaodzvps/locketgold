import SwiftUI

struct UpgradeView: View {
    @ObservedObject var notifications: NotificationManager
    @State private var username = ""
    @State private var userID = ""
    @State private var isLoading = false

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            ZStack(alignment: .topTrailing) {
                Circle()
                    .fill(Color.white.opacity(0.09))
                    .frame(width: 170, height: 170)
                    .blur(radius: 1)
                    .offset(x: 55, y: -65)
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 6) {
                        Image(systemName: "crown.fill")
                        Text("GOLD EXPERIENCE")
                    }
                    .font(.system(size: 10, weight: .bold))
                    .tracking(1.2)
                    .foregroundColor(Color.black.opacity(0.8))
                    .padding(.horizontal, 11)
                    .padding(.vertical, 7)
                    .background(Color.white.opacity(0.35), in: Capsule())

                    Text("Upgrade to\nLocket Gold")
                        .font(.system(size: 31, weight: .bold, design: .rounded))
                        .foregroundColor(.black)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("A polished interface concept for your premium experience.")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.black.opacity(0.72))
                        .lineSpacing(3)
                        .frame(maxWidth: 255, alignment: .leading)

                    HStack(spacing: 6) {
                        Image(systemName: "sparkles")
                        Text("Premium UI concept")
                    }
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.black.opacity(0.8))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(23)
            }
            .background(LinearGradient.gold, in: RoundedRectangle(cornerRadius: 25, style: .continuous))
            .clipShape(RoundedRectangle(cornerRadius: 25, style: .continuous))
            .shadow(color: Color.goldAccent.opacity(0.20), radius: 18, x: 0, y: 9)

            VStack(alignment: .leading, spacing: 14) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Try the upgrade flow")
                        .font(.system(size: 19, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                    Text("Enter sample details to preview the interface.")
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                }

                CustomTextField(title: "Username", placeholder: "Enter your username", icon: "person", text: $username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                CustomTextField(title: "User ID", placeholder: "Enter your user ID", icon: "number", text: $userID)
                    .keyboardType(.default)
                    .textInputAutocapitalization(.never)

                Button(action: runDemo) {
                    HStack(spacing: 9) {
                        if isLoading {
                            ProgressView().tint(.black)
                        } else {
                            Image(systemName: "sparkles")
                        }
                        Text(isLoading ? "Processing demo..." : "Preview Upgrade")
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(LinearGradient.gold, in: RoundedRectangle(cornerRadius: 15))
                }
                .disabled(isLoading)
                .buttonStyle(PressableButtonStyle())

                Text("Demo only. This screen does not upgrade an account or contact Locket services.")
                    .font(.system(size: 10))
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(18)
            .background(Color.cardBackground, in: RoundedRectangle(cornerRadius: 22))
            .overlay(RoundedRectangle(cornerRadius: 22).stroke(Color.cardBorder, lineWidth: 1))
        }
    }

    private func runDemo() {
        guard !username.trimmingCharacters(in: .whitespaces).isEmpty,
              !userID.trimmingCharacters(in: .whitespaces).isEmpty else {
            notifications.show("Please enter both sample fields.", style: .error)
            return
        }
        isLoading = true
        notifications.show("Previewing upgrade flow…", style: .loading, duration: 1.1)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            notifications.show("Demo completed successfully.", style: .success)
        }
    }
}
