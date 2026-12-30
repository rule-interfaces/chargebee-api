public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct UsageCharges: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var usageCharges: Chargebee.Path.Subscription.UsageCharges { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.UsageCharges {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        featureId: ChargebeeContracts1.Subscriptions.UsageCharges.Request.ListQuery.FeatureId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.UsageCharges.Reply.List {
        try await self.contract.subscriptions.usageCharges.list(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.UsageCharges.Request.ListQuery(limit: limit, offset: offset, featureId: featureId),
            ChargebeeContracts1.Subscriptions.UsageCharges.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
