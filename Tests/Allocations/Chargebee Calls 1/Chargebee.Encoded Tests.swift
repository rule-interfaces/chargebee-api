#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Chargebee_Calls_1
    import Chargebee_Contracts_4
    import Chargebee_Types
    import Chargebee_Types_1
    import HTTP
    import HTTP_Router
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Create an event of a hosted page`() {
            let api = ChargebeeContracts.API(sending: { (_: HTTP.Router.Request) async throws(Swift.Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Chargebee.Path(api).hostedPages.events
            let json = Chargebee.Encoded(JSON.null)
            Self.record(
                "Chargebee.Path.HostedPages.Events.create(eventData:occurredAt:chargebeeRequestOriginDevice:chargebeeRequestOriginUser:chargebeeRequestOriginUserEncoded:chargebeeRequestOriginIp:chargebeeEventActions:chargebeeEventEmail:chargebeeEventWebhook:chargebeeBusinessEntityId:)",
                within: {
                    do {
                        Benchmark.consume(
                            try await api.hostedPages.events.create(
                                ChargebeeContracts4.HostedPages.Events.Request.CreateHeaders(),
                                ChargebeeContracts4.HostedPages.Events.Request.Create(eventData: json)
                            )
                        )
                    } catch {}
                },
                {
                    do { Benchmark.consume(try await path.create(eventData: json)) } catch {}
                }
            )
        }
    }
#endif
