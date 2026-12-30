public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.PaymentSources {
    public struct CreateVoucherPaymentSource: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createVoucherPaymentSource: Chargebee.Path.PaymentSources.CreateVoucherPaymentSource { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateVoucherPaymentSource {
    public func create(
        customerId: String,
        voucherPaymentSource: ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Request.Create.VoucherPaymentSource? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Reply.Create {
        try await self.contract.paymentSources.createVoucherPaymentSource.create(
            ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.PaymentSources.CreateVoucherPaymentSource.Request.Create(customerId: customerId, voucherPaymentSource: voucherPaymentSource)
        )
    }
}
