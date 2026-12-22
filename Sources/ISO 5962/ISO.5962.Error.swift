public import ISO_5962_License_Expression

extension ISO.`5962` {
    @frozen public enum Error: Swift::Error, Equatable {
        case malformed
        case missing(String)
        case invalid(String)
        case unexpected(String)
        case duplicate(String)
    }
}

extension ISO.`5962`.Error: Swift.Hashable {}
