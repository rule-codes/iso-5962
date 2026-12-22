extension ISO.`5962`.Expression {
    @frozen public enum Error: Swift::Error, Equatable {
        case incomplete
        case unexpected(String)
        case invalid(String)
    }
}

extension ISO.`5962`.Expression.Error: Swift.Hashable {}
