#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee_Contracts_8
    import Chargebee_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Requests that hold JSON as text`() {
            let json = Chargebee.Encoded(JSON.null)
            Self.record("ChargebeeContracts8.BusinessRules.Request.Create.init(name:structuredExpression:id:description:tags:actionsOnSuccess:)", expected: 0) {
                Benchmark.consume(ChargebeeContracts8.BusinessRules.Request.Create(name: "a", structuredExpression: json))
            }
            Self.record("ChargebeeContracts8.BusinessRules.Draft.Request.Update.init(name:structuredExpression:description:tags:actionsOnSuccess:additional:)", expected: 0) {
                Benchmark.consume(ChargebeeContracts8.BusinessRules.Draft.Request.Update(name: "a", structuredExpression: json))
            }
        }
    }
#endif
