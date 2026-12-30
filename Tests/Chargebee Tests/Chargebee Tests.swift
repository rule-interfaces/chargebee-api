#if HTTPClient
    import Byte
    import Chargebee
    import Chargebee_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Chargebee Tests` {}

    extension `Chargebee Tests` {
        @Test
        func `the client sends a whole request to the site, with the key as the user of Basic credentials`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(
                    status: .ok,
                    headers: [],
                    content: #"{"usage_event":{"deduplication_id":"one","subscription_id":"s","usage_timestamp":1,"properties":{}}}"#.utf8.map(Byte.init(bitPattern:))
                )
            }
            let client = try Chargebee.client(at: Chargebee.origin(of: "acme-test"), key: "key", over: network)
            _ = try await Chargebee.Path(Chargebee.API(over: client)).usageEvents.create(
                deduplicationId: "one",
                subscriptionId: "s",
                usageTimestamp: 1,
                properties: .init(.object([]))
            )
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://acme-test.ingest.chargebee.com/api/v2/usage_events")
            #expect(request.headers[.authorization].map(\.text) == ["Basic a2V5Og=="])
            #expect(request.headers[.contentType].map(\.text) == ["application/x-www-form-urlencoded"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == "deduplication_id=one&subscription_id=s&usage_timestamp=1&properties=%7B%7D")
        }
    }
#endif
