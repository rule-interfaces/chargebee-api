public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct Invoices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var invoices: Chargebee.Path.Exports.Invoices { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Invoices {
    public func create(
        paymentOwner: ChargebeeContracts5.Exports.Invoices.Request.Create.PaymentOwner? = nil,
        invoice: ChargebeeContracts5.Exports.Invoices.Request.Create.Invoice? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Invoices.Reply.Create {
        try await self.contract.exports.invoices.create(
            ChargebeeContracts5.Exports.Invoices.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.Invoices.Request.Create(paymentOwner: paymentOwner, invoice: invoice)
        )
    }
}
