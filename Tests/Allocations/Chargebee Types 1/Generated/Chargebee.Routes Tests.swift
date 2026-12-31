#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Chargebee_Types_1
    import Form
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Chargebee.Encoded.Fields.shape", expected: 1) { Benchmark.consume(Chargebee.Encoded<Swift.Int64>.fields.shape) }
            do {
                var node = Form.Node.empty
                Self.record("Chargebee.Encoded.Fields.serialize(_:into:)", expected: 1) {
                    do { Benchmark.consume(try Chargebee.Encoded<Swift.Int64>.fields.serialize(Chargebee.Encoded(1), into: &node)) } catch {}
                }
            }
            Self.record("Chargebee.Indirect.init(_:)", expected: 1) { Benchmark.consume(Chargebee.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Chargebee.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Chargebee.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Chargebee.Indirect<Swift.Int64>.coder
                let value = Chargebee.Indirect<Swift.Int64>(1)
                var buffer = Chargebee.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Chargebee.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
