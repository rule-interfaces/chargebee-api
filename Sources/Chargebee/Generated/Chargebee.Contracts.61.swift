public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct RetrySegment: Sendable {
        package let contract: ChargebeeContracts.API
        package let retrySegmentId: String
    }
}

extension Chargebee.Path {
    public func retrySegment(_ retrySegmentId: String) -> Chargebee.Path.RetrySegment { .init(contract: contract, retrySegmentId: retrySegmentId) }
}

extension Chargebee.Path.RetrySegment {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.RetrySegments.Reply.Get {
        try await self.contract.retrySegments.get(
            retrySegmentId: self.retrySegmentId,
            ChargebeeContracts7.RetrySegments.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
