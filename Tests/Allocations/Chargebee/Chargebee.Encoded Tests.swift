#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Chargebee
    import Chargebee_Calls_1
    import Chargebee_Calls_2
    import Chargebee_Contracts_8
    import Chargebee_Types
    import Chargebee_Types_1
    import HTTP
    import HTTP_Router
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Update the draft of a business rule`() {
            let api = ChargebeeContracts.API(sending: { (_: HTTP.Router.Request) async throws(Swift.Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Chargebee.Path(api).businessRule("a").draft
            let json = Chargebee.Encoded(JSON.null)
            Self.record(
                "Chargebee.Path.BusinessRule.Draft.update(name:structuredExpression:description:tags:actionsOnSuccess:additional:chargebeeRequestOriginDevice:chargebeeRequestOriginUser:chargebeeRequestOriginUserEncoded:chargebeeRequestOriginIp:chargebeeEventActions:chargebeeEventEmail:chargebeeEventWebhook:chargebeeBusinessEntityId:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.businessRules.draft.update(
                                businessRuleId: "a",
                                ChargebeeContracts8.BusinessRules.Draft.Request.UpdateHeaders(),
                                ChargebeeContracts8.BusinessRules.Draft.Request.Update(name: "a", structuredExpression: json)
                            )
                        )
                    } catch {}
                },
                {
                    do { Benchmark.consume(try await path.update(name: "a", structuredExpression: json)) } catch {}
                }
            )
        }
    }
#endif
