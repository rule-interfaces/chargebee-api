public import Chargebee_Calls_1
public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path.Subscription {
    public struct RetrieveAdvanceInvoiceSchedule: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var retrieveAdvanceInvoiceSchedule: Chargebee.Path.Subscription.RetrieveAdvanceInvoiceSchedule { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.RetrieveAdvanceInvoiceSchedule {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.RetrieveAdvanceInvoiceSchedule.Reply.Get {
        try await self.contract.subscriptions.retrieveAdvanceInvoiceSchedule.get(
            subscriptionId: self.subscriptionId,
            ChargebeeContracts1.Subscriptions.RetrieveAdvanceInvoiceSchedule.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
