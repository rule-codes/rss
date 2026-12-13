# rssboard-org-rss

Use this package when you build or hold an RSS 2.0 feed (the RSS Advisory Board's specification) as Swift values: a channel, its items, enclosures and GUIDs. Start from `RSSBoard.RSS.Channel` and `RSSBoard.RSS.Item`. Links are `IETF.RFC.`3986`.URI` values and a cloud's domain is an `IETF.RFC.`1123`.Domain`. To write the feed as RSS 2.0 XML, add the `Rssboard RSS XML` product, enable the trait `W3CXML`, and encode `W3C.XML.Document(channel)`; without the trait the product is empty, and the package does not read RSS XML. For Foundation's `Codable`, add `Rssboard RSS Foundation Integration`. For podcast tags use apple-podcasts-rss, and for Dublin Core terms dublincore-org-dcmi-terms. If you publish a JSON Feed instead, use jsonfeed-org-json-feed.

## Laws

- `Rssboard RSS XML` writes a channel inside `<rss version="2.0">`: its title, link and description first, then each optional element only when present, then its items. Dates are RFC 5322 dates, skipped hours are written in ascending order, and a GUID always carries `isPermaLink`.
- An `RSSBoard.RSS.Image` is at most 144 wide and 400 high. A larger width or height is refused.
- An `RSSBoard.RSS.Hour` is 0 through 23. An integer literal outside that range traps.
- An `RSSBoard.RSS.GUID` is a permalink unless you say otherwise. A permalink must parse as a URI with a scheme. A GUID that is not a permalink accepts any text.
- `RSSBoard.RSS.Weekday` values are the full English day names, such as `Monday`.
- With `Rssboard RSS Foundation Integration`, decoding runs the same checks as the initializers. A GUID without `isPermaLink` decodes as a permalink. Missing `categories` and `items` decode as empty lists.
