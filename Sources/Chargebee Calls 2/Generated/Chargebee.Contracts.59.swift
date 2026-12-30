public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct SubscriptionEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var subscriptionEntitlements: Chargebee.Path.Subscription.SubscriptionEntitlements { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.SubscriptionEntitlements {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.Reply.List {
        try await self.contract.subscriptions.subscriptionEntitlements.list(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
