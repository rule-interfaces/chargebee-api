public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct RetrieveWithScheduledChanges: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var retrieveWithScheduledChanges: Chargebee.Path.Subscription.RetrieveWithScheduledChanges { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.RetrieveWithScheduledChanges {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.RetrieveWithScheduledChanges.Reply.Get {
        try await self.contract.subscriptions.retrieveWithScheduledChanges.get(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.RetrieveWithScheduledChanges.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
