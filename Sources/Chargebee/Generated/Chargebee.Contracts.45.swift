public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct PaymentVoucher: Sendable {
        package let contract: ChargebeeContracts.API
        package let paymentVoucherId: String
    }
}

extension Chargebee.Path {
    public func paymentVoucher(_ paymentVoucherId: String) -> Chargebee.Path.PaymentVoucher { .init(contract: contract, paymentVoucherId: paymentVoucherId) }
}

extension Chargebee.Path.PaymentVoucher {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PaymentVouchers.Reply.Get {
        try await self.contract.paymentVouchers.get(
            paymentVoucherId: self.paymentVoucherId,
            ChargebeeContracts7.PaymentVouchers.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
