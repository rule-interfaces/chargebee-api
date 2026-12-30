public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct RenewalEstimate: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var renewalEstimate: Chargebee.Path.Subscription.RenewalEstimate { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.RenewalEstimate {
    public func get(
        includeDelayedCharges: Bool? = nil,
        useExistingBalances: Bool? = nil,
        ignoreScheduledCancellation: Bool? = nil,
        ignoreScheduledChanges: Bool? = nil,
        excludeTaxType: ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery.ExcludeTaxType? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.RenewalEstimate.Reply.Get {
        try await self.contract.subscriptions.renewalEstimate.get(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery(
                includeDelayedCharges: includeDelayedCharges,
                useExistingBalances: useExistingBalances,
                ignoreScheduledCancellation: ignoreScheduledCancellation,
                ignoreScheduledChanges: ignoreScheduledChanges,
                excludeTaxType: excludeTaxType
            ),
            ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
