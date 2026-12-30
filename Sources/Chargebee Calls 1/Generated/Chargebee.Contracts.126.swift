public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct PaymentVouchers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentVouchers: Chargebee.Path.PaymentVouchers { .init(contract: contract) }
}

extension Chargebee.Path.PaymentVouchers {
    public func create(
        customerId: String,
        paymentSourceId: String? = nil,
        voucherPaymentSource: ChargebeeContracts7.PaymentVouchers.Request.Create.VoucherPaymentSource? = nil,
        invoiceAllocations: ChargebeeContracts7.PaymentVouchers.Request.Create.InvoiceAllocations? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentVouchers.Reply.Create {
        try await self.contract.paymentVouchers.create(
            ChargebeeContracts7.PaymentVouchers.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.PaymentVouchers.Request.Create(
                customerId: customerId,
                paymentSourceId: paymentSourceId,
                voucherPaymentSource: voucherPaymentSource,
                invoiceAllocations: invoiceAllocations
            )
        )
    }
}
