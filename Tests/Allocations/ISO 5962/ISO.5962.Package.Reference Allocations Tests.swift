#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO
    import ISO_5962
    import Testing

    extension Allocations {
        static let reference = ISO.`5962`.Package.Reference(category: .other, locator: .other(type: "a", locator: "a"), comment: "a")

        @Test
        func `ISO.5962.Package.Reference.json builds one JSON object`() {
            Self.record("ISO.`5962`.Package.Reference.json", expected: 3) {
                Benchmark.consume(Self.reference.json)
            }
        }
    }
#endif
