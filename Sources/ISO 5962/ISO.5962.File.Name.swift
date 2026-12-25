public import ISO_5962_License_Expression

extension ISO.`5962`.File {
    @frozen public struct Name: Hashable {
        public let text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}
