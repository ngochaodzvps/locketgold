import SwiftUI

struct SidebarView: View {
    @Binding var isDarkMode: Bool
    let close: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 12).fill(LinearGradient.gold).frame(width: 42, height: 42)
                    Image(systemName: "sparkles").foregroundColor(.black).font(.headline)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text("Locket Gold").font(.headline).foregroundColor(.primary)
                    Text("Your premium space").font(.caption).foregroundColor(.secondary)
                }
                Spacer()
                Button(action: close) {
                    Image(systemName: "xmark")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.secondary)
                        .frame(width: 34, height: 34)
                        .background(Color.cardBackground, in: Circle())
                }
            }
            .padding(.bottom, 30)

            Text("MENU")
                .font(.system(size: 10, weight: .bold))
                .tracking(1.5)
                .foregroundColor(.secondary)
                .padding(.bottom, 12)

            SidebarRow(icon: "house.fill", title: "Home", selected: true, action: close)
            SidebarRow(icon: "crown.fill", title: "Locket Gold", action: close)
            SidebarRow(icon: "network", title: "DNS Profile", action: close)

            Divider().overlay(Color.cardBorder).padding(.vertical, 22)

            Text("PREFERENCES")
                .font(.system(size: 10, weight: .bold))
                .tracking(1.5)
                .foregroundColor(.secondary)
                .padding(.bottom, 12)

            HStack(spacing: 12) {
                Image(systemName: isDarkMode ? "moon.fill" : "sun.max.fill")
                    .frame(width: 22)
                    .foregroundColor(.goldAccent)
                Text("Dark appearance")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.primary)
                Spacer()
                Toggle("Dark appearance", isOn: $isDarkMode)
                    .labelsHidden()
                    .tint(.goldAccent)
            }
            .padding(.vertical, 12)

            Spacer()

            VStack(alignment: .leading, spacing: 5) {
                Text("LOCKET GOLD").font(.system(size: 10, weight: .bold)).tracking(1.2).foregroundColor(.secondary)
                Text("UI DEMO • v1.0.0").font(.caption2).foregroundColor(.secondary)
                Text("Designed by MHAO.DEV").font(.caption2).foregroundColor(.secondary)
            }
            .padding(15)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.cardBackground, in: RoundedRectangle(cornerRadius: 16))
        }
        .padding(.horizontal, 20)
        .padding(.top, 58)
        .padding(.bottom, 25)
        .frame(maxHeight: .infinity)
        .background(Color.appBackground.ignoresSafeArea())
        .shadow(color: .black.opacity(0.18), radius: 24, x: 8, y: 0)
    }
}

private struct SidebarRow: View {
    let icon: String
    let title: String
    var selected = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 13) {
                Image(systemName: icon).frame(width: 22)
                Text(title).font(.system(size: 14, weight: selected ? .semibold : .medium))
                Spacer()
                if selected { Circle().fill(Color.goldAccent).frame(width: 6, height: 6) }
            }
            .foregroundColor(selected ? .goldAccent : .primary)
            .padding(.horizontal, 13)
            .padding(.vertical, 14)
            .background(selected ? Color.goldAccent.opacity(0.10) : Color.clear, in: RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}
