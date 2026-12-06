import SwiftUI

struct DNSProfileView: View {
    @ObservedObject var notifications: NotificationManager

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeading(title: "DNS Profile", subtitle: "A dedicated area for profile-related information.")
            HStack(alignment: .top, spacing: 13) {
                Image(systemName: "network")
                    .font(.system(size: 21, weight: .semibold))
                    .foregroundColor(.goldAccent)
                    .frame(width: 46, height: 46)
                    .background(Color.goldAccent.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
                VStack(alignment: .leading, spacing: 5) {
                    Text("Download DNS Profile")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.primary)
                    Text("Preview the download interaction and installation guidance.")
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                        .lineSpacing(3)
                }
                Spacer(minLength: 0)
            }

            Button {
                notifications.show("DNS profile download is not configured in this UI demo.", style: .info)
            } label: {
                HStack {
                    Image(systemName: "arrow.down.to.line")
                    Text("Download Profile")
                    Spacer()
                    Image(systemName: "chevron.right").font(.caption.bold())
                }
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.primary)
                .padding(15)
                .background(Color.appBackground, in: RoundedRectangle(cornerRadius: 14))
                .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.cardBorder, lineWidth: 1))
            }
            .buttonStyle(.plain)

            Label("Demo interface — no configuration profile is installed.", systemImage: "info.circle")
                .font(.system(size: 10))
                .foregroundColor(.secondary)
        }
        .padding(18)
        .background(Color.cardBackground, in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(Color.cardBorder, lineWidth: 1))
    }
}
