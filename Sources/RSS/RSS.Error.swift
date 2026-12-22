extension RSS {
    public enum Error: Swift::Error, Equatable {
        case itemRequiresTitleOrDescription
        case imageWidthExceedsMaximum(_ width: Int)
        case imageHeightExceedsMaximum(_ height: Int)
        case invalidPermalink(_ value: String)
    }
}

extension RSS.Error: Swift.Hashable {}
