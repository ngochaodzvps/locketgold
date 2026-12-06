import SwiftUI

struct ExampleImagesView: View {
    @State private var selected: Int? = nil
    private let samples: [(String, String, String)] = [
        ("goldenhour", "Gold aesthetic", "sparkles"),
        ("memories", "Shared moments", "photo.on.rectangle.angled"),
        ("premium", "Premium details", "crown.fill")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 13) {
            SectionHeading(title: "A closer look", subtitle: "A few visual directions for the experience.")
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(samples.indices, id: \.self) { index in
                        Button { selected = index } label: {
                            ZStack(alignment: .bottomLeading) {
                                RoundedRectangle(cornerRadius: 19)
                                    .fill(LinearGradient(colors: [Color.goldAccent.opacity(0.95), Color(red: 0.34, green: 0.27, blue: 0.16)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                Circle().fill(Color.white.opacity(0.20)).frame(width: 110).blur(radius: 1).offset(x: 70, y: -35)
                                Image(systemName: samples[index].2)
                                    .font(.system(size: 34, weight: .light))
                                    .foregroundColor(.white.opacity(0.95))
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                                Text(samples[index].1)
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(.white)
                                    .padding(13)
                            }
                            .frame(width: 150, height: 174)
                            .clipShape(RoundedRectangle(cornerRadius: 19))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .sheet(item: Binding(
            get: { selected.map { SampleSelection(id: $0) } },
            set: { selected = $0?.id }
        )) { item in
            VStack(spacing: 16) {
                Image(systemName: samples[item.id].2)
                    .font(.system(size: 58, weight: .light))
                    .foregroundColor(.goldAccent)
                Text(samples[item.id].1).font(.title2.bold())
                Text("Illustrative UI placeholder")
                    .font(.caption).foregroundColor(.secondary)
                Button("Close") { selected = nil }
                    .buttonStyle(.borderedProminent)
                    .tint(.goldAccent)
            }
            .padding(40)
        }
    }
}

private struct SampleSelection: Identifiable {
    let id: Int
}

struct SectionHeading: View {
    let title: String
    let subtitle: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.system(size: 19, weight: .bold, design: .rounded)).foregroundColor(.primary)
            Text(subtitle).font(.system(size: 12)).foregroundColor(.secondary)
        }
    }
}
