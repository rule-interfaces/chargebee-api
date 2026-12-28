import Byte
import Chargebee
import Chargebee_Test_Support
import Testing

@Suite struct `Chargebee.API.Laws Tests` {}

extension `Chargebee.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Chargebee.API.Call = .subscriptions(.removeCoupons(.init(subscriptionId: "sub", .init(), .init(couponIds: ["a"]))))
        let api = Chargebee.API(sending: { request in
            guard request.target.reference == "/api/v2/subscriptions/sub/remove_coupons" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok)
        })

        #expect(try Chargebee.API.router.request(for: call).target.reference == "/api/v2/subscriptions/sub/remove_coupons")
        #expect(try Chargebee.API.Laws.reads(call))
        await #expect(throws: Chargebee.Failure.unreadable) {
            _ = try await Chargebee.Path(api).subscription("sub").removeCoupons(.init(), .init(couponIds: ["a"]))
        }
    }
}
