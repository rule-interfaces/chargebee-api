#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_4
    import Chargebee_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Requests that hold JSON as text`() {
            let json = Chargebee.Encoded(JSON.null)
            Self.record("ChargebeeContracts4.HostedPages.Events.Request.Create.init(eventData:occurredAt:)", expected: 0) {
                Benchmark.consume(ChargebeeContracts4.HostedPages.Events.Request.Create(eventData: json))
            }
        }
    }
#endif
