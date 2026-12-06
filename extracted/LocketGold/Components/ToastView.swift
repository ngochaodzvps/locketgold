import SwiftUI

struct ToastView: View {
    let toast: AppToast

    private var icon: String {
        switch toast.style {
        case .success: return "checkmark.circle.fill"
        case .error: return "exclamationmark.circle.fill"
        case .loading: return "arrow.triangle.2.circlepath"
        case .info: return "info.circle.fill"
        }
    }

    private var tint: Color {
        switch toast.style {
        case .success: return .green
        case .error: return .red
        case .loading: return .goldAccent
        case .info: return .blue
        }
    }

    var body: some View {
        HStack(spacing: 11) {
            if toast.style == .loading {
                ProgressView().tint(tint)
            } else {
                Image(systemName: icon).foregroundColor(tint).font(.system(size: 18))
            }
            Text(toast.message)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.primary)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 14)
        .background(Color.cardBackground, in: RoundedRectangle(cornerRadius: 15))
        .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.cardBorder, lineWidth: 1))
        .shadow(color: .black.opacity(0.12), radius: 15, x: 0, y: 7)
    }
}
