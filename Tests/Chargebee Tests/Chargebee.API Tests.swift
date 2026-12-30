import Byte
import Chargebee
import Chargebee_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Chargebee.API Tests` {}

extension `Chargebee.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Chargebee.Path {
        Chargebee.Path(
            Chargebee.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static func sent(_ call: Chargebee.API.Call) throws -> (reference: Swift.String, body: Swift.String) {
        let request = try Chargebee.API.router.request(for: call)
        return (request.target.reference ?? "", text(request.content))
    }

    @Test
    func `a new customer is sent as a form, with metadata as one text of JSON`() throws {
        let call = Chargebee.API.Call.customers(
            .create(
                .init(
                    .init(),
                    .init(
                        firstName: "Ada",
                        metaData: .init(try Self.json(#"{"plan":"pro"}"#)),
                        billingAddress: .init(firstName: "Ada")
                    )
                )
            )
        )
        let sent = try Self.sent(call)

        #expect(sent.reference == "/api/v2/customers")
        #expect(sent.body == "first_name=Ada&meta_data=%7B%22plan%22%3A%22pro%22%7D&billing_address%5Bfirst_name%5D=Ada")
        #expect(try Chargebee.API.Laws.reads(call))
    }

    @Test
    func `a list in a form is numbered`() throws {
        let call = Chargebee.API.Call.subscriptions(
            .removeCoupons(.init(subscriptionId: "8gsnbYfsMLds", .init(), .init(couponIds: ["first", "second"])))
        )
        let sent = try Self.sent(call)

        #expect(sent.reference == "/api/v2/subscriptions/8gsnbYfsMLds/remove_coupons")
        #expect(sent.body == "coupon_ids%5B0%5D=first&coupon_ids%5B1%5D=second")
        #expect(try Chargebee.API.Laws.reads(call))
    }

    @Test
    func `the example of a filter is sent with its operator`() throws {
        let call = Chargebee.API.Call.subscriptions(
            .list(.init(.init(limit: 2, id: .init(is: "8gsnbYfsMLds")), .init()))
        )

        let sent = try Self.sent(call)

        #expect(sent.reference == "/api/v2/subscriptions?limit=2&id%5Bis%5D=8gsnbYfsMLds")
        #expect(try Chargebee.API.Laws.reads(call))
    }

    @Test
    func `the properties of a usage event are one text of JSON`() throws {
        let call = Chargebee.API.Call.usageEvents(
            .create(
                .init(
                    .init(),
                    .init(
                        deduplicationId: "one",
                        subscriptionId: "sub-1",
                        usageTimestamp: 1_738_732_394_123,
                        properties: .init(try Self.json(#"{"status":200}"#))
                    )
                )
            )
        )
        let sent = try Self.sent(call)

        #expect(sent.reference.hasSuffix(".ingest.chargebee.com/api/v2/usage_events"))
        #expect(sent.body == "deduplication_id=one&subscription_id=sub-1&usage_timestamp=1738732394123&properties=%7B%22status%22%3A200%7D")
        #expect(try Chargebee.API.Laws.reads(call))
    }

    @Test
    func `the reply to a usage event is read`() async throws {
        let chargebee = Self.answering(
            .ok,
            #"{"usage_event":{"deduplication_id":"one","subscription_id":"sub-1","usage_timestamp":1738732394123,"properties":{"status":200}}}"#
        )
        let reply = try await chargebee.usageEvents.create(
            deduplicationId: "one",
            subscriptionId: "sub-1",
            usageTimestamp: 1_738_732_394_123,
            properties: .init(try Self.json(#"{"status":200}"#))
        )

        #expect(reply.usageEvent.subscriptionId == "sub-1")
        #expect(reply.usageEvent.usageTimestamp == 1_738_732_394_123)
    }

    @Test(
        arguments: [
            (
                #"{"message":"id : already used","type":"invalid_request","api_error_code":"duplicate_entry","param":"id","http_status_code":400}"#,
                "duplicate_entry", "invalid_request", "id", "id : already used"
            ),
            ("Bad Gateway", nil, nil, nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Chargebee's code, kind, parameter and words`(
        body: Swift.String,
        code: Swift.String?,
        kind: Swift.String?,
        parameter: Swift.String?,
        reason: Swift.String?
    ) async {
        let chargebee = Self.answering(.badRequest, body)

        await #expect(throws: Chargebee.Failure.refused(.badRequest, code: code, kind: kind, parameter: parameter, reason: reason)) {
            _ = try await chargebee.usageEvents.create(
                deduplicationId: "one",
                subscriptionId: "sub-1",
                usageTimestamp: 1,
                properties: .init(.null)
            )
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Chargebee.Failure.refused(.badRequest, code: "param_wrong_value", kind: "invalid_request", parameter: "id", reason: "bad")
        var response = HTTP.Router.Response(status: .ok)
        try Chargebee.Failure.refusal.serialize(failure, into: &response)

        #expect(try Chargebee.Failure.refusal.parse(&response) == failure)
    }
}
