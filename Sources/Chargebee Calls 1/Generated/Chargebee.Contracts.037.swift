public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.UnbilledCharges {
    public struct InvoiceUnbilledCharges: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.UnbilledCharges {
    public var invoiceUnbilledCharges: Chargebee.Path.UnbilledCharges.InvoiceUnbilledCharges { .init(contract: contract) }
}

extension Chargebee.Path.UnbilledCharges.InvoiceUnbilledCharges {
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges.Reply.Create {
        try await self.contract.unbilledCharges.invoiceUnbilledCharges.create(
            ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges.Request.Create(subscriptionId: subscriptionId, customerId: customerId)
        )
    }
}
