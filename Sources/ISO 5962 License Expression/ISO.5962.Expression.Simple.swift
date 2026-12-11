extension ISO.`5962`.Expression {
    @frozen public enum Simple: Sendable, Hashable {
        case license(String)
        case later(String)
        case reference(String, document: String?)
    }
}
