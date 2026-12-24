# rss

Use this package when you build or hold an RSS 2.0 feed (the RSS Advisory Board's specification) as Swift values: a channel, its items, enclosures and GUIDs.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/rss", branch: "main")`
- `.product(name: "RSS", package: "rss")`
- `.product(name: "RSS XML", package: "rss")`
- `.product(name: "RSS Foundation Integration", package: "rss")`

## Products

- `RSS` (library)
- `RSS XML` (library)
- `RSS Foundation Integration` (library)

## Traits

- `W3CXML`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### RSS

- `RSS` (enum)
- `RSS.Category` (struct)
- `RSS.Category.Taxonomy` (struct)
- `RSS.Channel` (struct)
- `RSS.Channel.Skip` (struct)
- `RSS.Cloud` (struct)
- `RSS.Cloud.Protocol` (struct)
- `RSS.Enclosure` (struct)
- `RSS.Error` (enum)
- `RSS.GUID` (struct)
- `RSS.Hour` (struct)
- `RSS.Image` (struct)
- `RSS.Item` (struct)
- `RSS.Source` (struct)
- `RSS.Text` (enum)
- `RSS.Text.Input` (struct)
- `RSS.Weekday` (enum)

### RSS_XML

- `RSS.Document` (struct)
- `RSS.Parse` (enum)
- `RSS.Parse.Error` (enum)
- `RSS.Parse.Extension` (struct)
- `RSS.Parse.Omission` (struct)
- `RSS.Parse.Omission.Reason` (enum)
- `RSS.Parse.Report` (struct)
- `RSS.Version` (enum)
