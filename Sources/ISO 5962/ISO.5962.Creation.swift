public import ISO_5962_License_Expression
public import ISO_8601
public import Version

extension ISO.`5962` {
    @frozen public struct Creation: Sendable, Hashable {
        public let created: ISO.`8601`.DateTime
        public let creators: [ISO.`5962`.Creator]
        public let licenseListVersion: Version.Tools?
        public let comment: String?

        public init(
            created: ISO.`8601`.DateTime,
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

extension ISO.`5962`.Creation {
    @available(
        *,
        deprecated,
        message: "pass licenseListVersion as a Version.Tools, such as Version.Tools(parsing: text), which is nil for text that is no M.N or M.N.P version"
    )
    public init(
        created: ISO.`8601`.DateTime,
        creators: [ISO.`5962`.Creator],
        // swift-linter:disable:next raw concept
        // REASON: the deprecated forwarder of the String form; it parses the text into Version.Tools.
        licenseListVersion: String,
        comment: String? = nil
    ) throws(ISO.`5962`.Error) {
        guard let version = Version.Tools(parsing: licenseListVersion) else { throw .invalid("licenseListVersion") }
        try self.init(created: created, creators: creators, licenseListVersion: version, comment: comment)
    }
}
