#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_7
    import Chargebee_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Requests that hold JSON as text`() {
            let json = Chargebee.Encoded(JSON.null)
            Self.record("ChargebeeContracts7.UsageEvents.Request.Create.init(deduplicationId:subscriptionId:usageTimestamp:properties:)", expected: 0) {
                Benchmark.consume(ChargebeeContracts7.UsageEvents.Request.Create(deduplicationId: "a", subscriptionId: "a", usageTimestamp: 1, properties: json))
            }
        }
    }
#endif
