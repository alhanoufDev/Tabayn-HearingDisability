//  Created by Miznah Almodaibri

import WidgetKit
import SwiftUI

nonisolated struct Entry: TimelineEntry {
    let date: Date
    let favorites: [FavoriteQuestion]
}

nonisolated struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> Entry {
        Entry(date: .now, favorites: [])
    }
    func getSnapshot(in context: Context, completion: @escaping (Entry) -> Void) {
        completion(Entry(date: .now, favorites: FavoritesStore.load()))
    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> Void) {
        let entry = Entry(date: .now, favorites: FavoritesStore.load())
        completion(Timeline(entries: [entry], policy: .never))
    }
}
//  Created by Miznah Almodaibri

struct TabaynWidgetView: View {
    let entry: Entry
    @Environment(\.widgetFamily) private var family

    var body: some View {
        Group {
            if let first = entry.favorites.first {
                switch family {
                case .systemMedium:
                    HStack(alignment: .top, spacing: 12) {
                        ForEach(entry.favorites.prefix(3)) { item in
                            Link(destination: item.url) { story(item) }
                        }
                    }
                case .accessoryCircular:
                    photo(first).clipShape(Circle()).widgetURL(first.url)
                default:
                    story(first).widgetURL(first.url)
                }
            } else {
                Text("ميّز سؤالك بالنجمة ⭐️")
                    .multilineTextAlignment(.center)
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .containerBackground(.fill.tertiary, for: .widget)
    }

    private func story(_ item: FavoriteQuestion) -> some View {
        VStack(spacing: 6) {
            photo(item)
                .frame(width: 80, height: 80)
                .clipShape(Circle())
                .padding(3)
                .overlay(Circle().stroke(.teal, lineWidth: 3))

            Text(item.question)
                .font(.custom("GeezaPro-Bold", size: 12))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity)
    }

    @ViewBuilder
    private func photo(_ item: FavoriteQuestion) -> some View {
        if let url = FavoritesStore.imageURL(item.video),
           let image = UIImage(contentsOfFile: url.path) {
            Image(uiImage: image).resizable().scaledToFill()
        } else {
            Image(systemName: "hand.wave.fill").font(.title)
        }
    }
}

struct TabaynWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "TabaynWidget", provider: Provider()) { entry in
            TabaynWidgetView(entry: entry)
        }
        .configurationDisplayName("سؤالك بضغطة")
        .description("أسئلتك المفضلة")
        .supportedFamilies([.systemSmall, .systemMedium, .accessoryCircular])
    }
}
