public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path.OmnichannelSubscription {
    public struct OmnichannelTransactions: Sendable {
        package let contract: ChargebeeContracts.API
        package let omnichannelSubscriptionId: String
    }
}

extension Chargebee.Path.OmnichannelSubscription {
    public var omnichannelTransactions: Chargebee.Path.OmnichannelSubscription.OmnichannelTransactions { .init(contract: contract, omnichannelSubscriptionId: omnichannelSubscriptionId) }
}

extension Chargebee.Path.OmnichannelSubscription.OmnichannelTransactions {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions.Reply.List {
        try await self.contract.omnichannelSubscriptions.omnichannelTransactions.list(
            omnichannelSubscriptionId: self.omnichannelSubscriptionId,
            ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
