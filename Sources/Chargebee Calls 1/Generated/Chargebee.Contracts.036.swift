public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.UnbilledCharges {
    public struct InvoiceNowEstimate: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.UnbilledCharges {
    public var invoiceNowEstimate: Chargebee.Path.UnbilledCharges.InvoiceNowEstimate { .init(contract: contract) }
}

extension Chargebee.Path.UnbilledCharges.InvoiceNowEstimate {
    public func create(
        subscriptionId: String? = nil,
        customerId: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate.Reply.Create {
        try await self.contract.unbilledCharges.invoiceNowEstimate.create(
            ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate.Request.Create(subscriptionId: subscriptionId, customerId: customerId)
        )
    }
}
