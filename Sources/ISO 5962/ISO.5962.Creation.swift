public import ISO_5962_License_Expression
public import ISO_8601_1
public import Version

extension ISO.`5962` {
    @frozen public struct Creation: Hashable {
        public let created: ISO.`8601`.`1`.DateTime
        public let creators: [ISO.`5962`.Creator]
        public let licenseListVersion: Version.Tools?
        public let comment: String?

        public init(
            created: ISO.`8601`.`1`.DateTime,
            creators: [ISO.`5962`.Creator],
            licenseListVersion: Version.Tools? = nil,
            comment: String? = nil
        ) throws(ISO.`5962`.Error) {
            guard created.offset == .utc else { throw .invalid("created") }
            guard !creators.isEmpty else { throw .missing("creators") }
            self.created = created
            self.creators = creators
            self.licenseListVersion = licenseListVersion
            self.comment = comment
        }
    }
}
