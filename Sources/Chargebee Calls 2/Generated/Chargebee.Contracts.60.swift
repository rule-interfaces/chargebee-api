public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription.SubscriptionEntitlements {
    public struct SetAvailability: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription.SubscriptionEntitlements {
    public var setAvailability: Chargebee.Path.Subscription.SubscriptionEntitlements.SetAvailability { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.SubscriptionEntitlements.SetAvailability {
    public func create(
        isEnabled: Bool,
        subscriptionEntitlements: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.Create.SubscriptionEntitlements? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Reply.Create {
        try await self.contract.subscriptions.subscriptionEntitlements.setAvailability.create(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.Create(isEnabled: isEnabled, subscriptionEntitlements: subscriptionEntitlements)
        )
    }
}
