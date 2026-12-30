public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct OmnichannelOneTimeOrder: Sendable {
        package let contract: ChargebeeContracts.API
        package let omnichannelOneTimeOrderId: String
    }
}

extension Chargebee.Path {
    public func omnichannelOneTimeOrder(_ omnichannelOneTimeOrderId: String) -> Chargebee.Path.OmnichannelOneTimeOrder {
        .init(contract: contract, omnichannelOneTimeOrderId: omnichannelOneTimeOrderId)
    }
}

extension Chargebee.Path.OmnichannelOneTimeOrder {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelOneTimeOrders.Reply.Get {
        try await self.contract.omnichannelOneTimeOrders.get(
            omnichannelOneTimeOrderId: self.omnichannelOneTimeOrderId,
            ChargebeeContracts7.OmnichannelOneTimeOrders.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
