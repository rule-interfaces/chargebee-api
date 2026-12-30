#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Chargebee
    import Chargebee_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        // CEILING: A URI keeps its own text, and the site's origin is written before it is read.
        @Test
        func `Origin of a site`() {
            let site: Chargebee.Site = "acme-test"
            Self.record("Chargebee.origin(of:)", expected: 4) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Chargebee.origin(of: site))
                } catch {}
            }
        }

        // CEILING: The HTTP client with the origin and the credentials is a chain of closures over the transport.
        // It keeps the origins it answers for and the client as it was, for an address of another host.
        @Test
        func `Client with the key`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            let origin = try Chargebee.origin(of: "acme-test")
            let key: Chargebee.Key = "secret"
            Self.record("Chargebee.client(at:key:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Chargebee.client(at: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
