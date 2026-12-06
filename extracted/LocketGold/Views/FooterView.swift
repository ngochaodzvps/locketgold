import SwiftUI

struct FooterView: View {
    var body: some View {
        VStack(spacing: 9) {
            Image(systemName: "sparkles")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.goldAccent)
            Text("Locket Gold")
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundColor(.primary)
            Text("A native iOS interface concept.")
                .font(.system(size: 11))
                .foregroundColor(.secondary)
            Text("© 2026  •  Designed by MHAO.DEV")
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(.secondary)
            Text("Version 1.0.0 • UI DEMO")
                .font(.system(size: 9, weight: .medium))
                .tracking(0.7)
                .foregroundColor(Color.secondary.opacity(0.65))
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 8)
    }
}
