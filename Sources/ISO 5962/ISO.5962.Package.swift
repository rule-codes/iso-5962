public import IETF_RFC_3986
public import ISO_5962_License_Expression
import Product_Macro

extension ISO.`5962` {
    @Memberwise
    @frozen public struct Package: Sendable, Hashable {
        public let identifier: ISO.`5962`.Identifier
        public let name: String
        @Default(nil) public let versionInfo: String?
        // swift-linter:disable:next raw concept
        // REASON: SPDX's packageFileName, the package's file name or a relative directory path as the document's author wrote it, not a path on this file system; looked at Path and Path.Component, which hold this platform's names and aren't among this package's dependencies.
        @Default(nil) public let fileName: String?
        @Default(nil) public let supplier: ISO.`5962`.Assertion<ISO.`5962`.Creator>?
        @Default(nil) public let originator: ISO.`5962`.Assertion<ISO.`5962`.Creator>?
        public let downloadLocation: ISO.`5962`.Assertion<IETF.RFC.`3986`.URI>
        @Default(ISO.`5962`.Package.Analysis.analyzed(nil)) public let analysis: ISO.`5962`.Package.Analysis
        @Default([]) public let checksums: [ISO.`5962`.Checksum]
        @Default(nil) public let homepage: ISO.`5962`.Assertion<IETF.RFC.`3986`.URI>?
        @Default(nil) public let sourceInfo: String?
        public let licenseConcluded: ISO.`5962`.Assertion<ISO.`5962`.Expression>
        @Default([]) public let licenseInfoFromFiles: [ISO.`5962`.Assertion<ISO.`5962`.Expression.Simple>]
        public let licenseDeclared: ISO.`5962`.Assertion<ISO.`5962`.Expression>
        @Default(nil) public let licenseComments: String?
        public let copyrightText: ISO.`5962`.Assertion<String>
        @Default(nil) public let summary: String?
        @Default(nil) public let description: String?
        @Default(nil) public let comment: String?
        @Default([]) public let externalRefs: [ISO.`5962`.Package.Reference]
        @Default([]) public let attributionTexts: [String]
        @Default([]) public let hasFiles: [ISO.`5962`.Identifier]
        @Default([]) public let annotations: [ISO.`5962`.Annotation]
    }
}
