import Byte
import Chargebee
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `Chargebee.Failure Tests` {}

extension `Chargebee.Failure Tests` {
    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = Chargebee.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Chargebee.Failure.unreadable) {
            _ = try await Chargebee.Path(api).subscription("sub").removeCoupons(couponIds: ["a"])
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: Chargebee.Failure.unreachable) {
                _ = try await Chargebee.Path(Chargebee.API(over: network)).subscription("sub").removeCoupons(couponIds: ["a"])
            }
        }
    #endif
}
