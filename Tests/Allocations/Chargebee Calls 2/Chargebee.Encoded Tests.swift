#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Chargebee_Calls_1
    import Chargebee_Calls_2
    import Chargebee_Contracts_7
    import Chargebee_Contracts_8
    import Chargebee_Types
    import Chargebee_Types_1
    import HTTP
    import HTTP_Router
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Create a usage event`() {
            let api = ChargebeeContracts.API(sending: { (_: HTTP.Router.Request) async throws(Swift.Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Chargebee.Path(api).usageEvents
            let json = Chargebee.Encoded(JSON.null)
            Self.record(
                "Chargebee.Path.UsageEvents.create(deduplicationId:subscriptionId:usageTimestamp:properties:chargebeeRequestOriginDevice:chargebeeRequestOriginUser:chargebeeRequestOriginUserEncoded:chargebeeRequestOriginIp:chargebeeEventActions:chargebeeEventEmail:chargebeeEventWebhook:chargebeeBusinessEntityId:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.usageEvents.create(
                                ChargebeeContracts7.UsageEvents.Request.CreateHeaders(),
                                ChargebeeContracts7.UsageEvents.Request.Create(deduplicationId: "a", subscriptionId: "a", usageTimestamp: 1, properties: json)
                            )
                        )
                    } catch {}
                },
                {
                    do { Benchmark.consume(try await path.create(deduplicationId: "a", subscriptionId: "a", usageTimestamp: 1, properties: json)) } catch {}
                }
            )
        }

        @Test
        func `Create a business rule`() {
            let api = ChargebeeContracts.API(sending: { (_: HTTP.Router.Request) async throws(Swift.Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Chargebee.Path(api).businessRules
            let json = Chargebee.Encoded(JSON.null)
            Self.record(
                "Chargebee.Path.BusinessRules.create(name:structuredExpression:id:description:tags:actionsOnSuccess:chargebeeRequestOriginDevice:chargebeeRequestOriginUser:chargebeeRequestOriginUserEncoded:chargebeeRequestOriginIp:chargebeeEventActions:chargebeeEventEmail:chargebeeEventWebhook:chargebeeBusinessEntityId:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.businessRules.create(
                                ChargebeeContracts8.BusinessRules.Request.CreateHeaders(),
                                ChargebeeContracts8.BusinessRules.Request.Create(name: "a", structuredExpression: json)
                            )
                        )
                    } catch {}
                },
                {
                    do { Benchmark.consume(try await path.create(name: "a", structuredExpression: json)) } catch {}
                }
            )
        }
    }
#endif
