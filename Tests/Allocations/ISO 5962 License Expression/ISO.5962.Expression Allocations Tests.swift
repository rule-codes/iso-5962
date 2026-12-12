#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO
    import ISO_5962_License_Expression
    import Testing

    extension Allocations {
        @Test
        func `ISO.5962.Expression.init(_:) tokenizes the text`() {
            Self.record("ISO.`5962`.Expression.init(_:)", expected: 2) {
                do throws(ISO.`5962`.Expression.Error) {
                    Benchmark.consume(try ISO.`5962`.Expression("MIT"))
                } catch {}
            }
        }
    }
#endif
