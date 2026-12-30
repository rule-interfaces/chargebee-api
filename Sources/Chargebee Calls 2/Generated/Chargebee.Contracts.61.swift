public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct EntitlementOverrides: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var entitlementOverrides: Chargebee.Path.Subscription.EntitlementOverrides { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.EntitlementOverrides {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.List {
        try await self.contract.subscriptions.entitlementOverrides.list(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        action: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.Action? = nil,
        entitlementOverrides: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.EntitlementOverrides? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.Create {
        try await self.contract.subscriptions.entitlementOverrides.create(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create(action: action, entitlementOverrides: entitlementOverrides)
        )
    }
}
