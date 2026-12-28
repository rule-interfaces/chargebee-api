public import Chargebee_Contracts_7
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path {
    public struct OmnichannelSubscription: Sendable {
        package let contract: ChargebeeContracts.API
        package let omnichannelSubscriptionId: String
    }
}

extension Chargebee.Path {
    public func omnichannelSubscription(_ omnichannelSubscriptionId: String) -> Chargebee.Path.OmnichannelSubscription {
        .init(contract: contract, omnichannelSubscriptionId: omnichannelSubscriptionId)
    }
}

extension Chargebee.Path.OmnichannelSubscription {
    public func move(
        _ headers: ChargebeeContracts7.OmnichannelSubscriptions.Request.MoveHeaders,
        _ request: ChargebeeContracts7.OmnichannelSubscriptions.Request.Move
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.Reply.Move {
        try await self.contract.omnichannelSubscriptions.move(omnichannelSubscriptionId: self.omnichannelSubscriptionId, headers, request)
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.Reply.Get {
        try await self.contract.omnichannelSubscriptions.get(
            omnichannelSubscriptionId: self.omnichannelSubscriptionId,
            ChargebeeContracts7.OmnichannelSubscriptions.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
